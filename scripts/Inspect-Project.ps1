<#
.SYNOPSIS
Read a local native MSBuild project without evaluating it.
.DESCRIPTION
PowerShell 5.1+ on Windows. Pass one local .vcxproj file. Example from the skill root:
  & .\scripts\Inspect-Project.ps1 -Project '.\App.vcxproj'
Returns JSON on stdout. Exit 0 means declarations were read, 2 means invalid
input, 3 means the file or XML could not be read. Never restores or builds.
Includes condition text and ancestry for review, without resolving imports,
Choose logic, property expansion, referenced files, packages.config or defaults.
Missing or conflicting declarations require inspection of the evaluated build.
Output can contain private paths. Use only with trusted local file paths.
#>
[CmdletBinding()]
param([string]$Project)

Set-StrictMode -Version 2
$ErrorActionPreference = 'Stop'
function Stop-ProjectInspection([int]$Code, [string]$Message) {
    [Console]::Error.WriteLine($Message)
    exit $Code
}
if ([string]::IsNullOrWhiteSpace($Project) -or [IO.Path]::GetExtension($Project) -ine '.vcxproj') {
    Stop-ProjectInspection 2 'Provide -Project with one local .vcxproj file.'
}
if ($Project -match '^[\\/]{2}|^[a-zA-Z]+://|::') {
    Stop-ProjectInspection 2 'Use a local filesystem path, not a network, URL or provider path.'
}
try {
    $item = Get-Item -LiteralPath $Project
    if ($item -isnot [IO.FileInfo] -or $item.FullName.StartsWith('\\')) {
        Stop-ProjectInspection 2 'Expected a local .vcxproj file.'
    }
    $settings = [System.Xml.XmlReaderSettings]::new()
    $settings.DtdProcessing = [System.Xml.DtdProcessing]::Prohibit
    $settings.XmlResolver = $null
    $settings.MaxCharactersInDocument = 16777216
    $document = [System.Xml.XmlDocument]::new()
    $document.XmlResolver = $null
    $stream = $item.OpenRead()
    try {
        $reader = [System.Xml.XmlReader]::Create($stream, $settings)
        try { $document.Load($reader) } finally { $reader.Dispose() }
    } finally { $stream.Dispose() }
    $root = $document.DocumentElement
    if ($root.LocalName -cne 'Project' -or $root.NamespaceURI -notin @('', 'http://schemas.microsoft.com/developer/msbuild/2003')) {
        Stop-ProjectInspection 2 'Expected an MSBuild Project root with a supported namespace.'
    }
    $names = @(
        'ProjectConfiguration','ConfigurationType','PlatformToolset','WindowsTargetPlatformVersion',
        'WindowsTargetPlatformMinVersion','LanguageStandard','UseWinUI','WindowsPackageType',
        'WindowsAppSDKSelfContained','WindowsAppSdkBootstrapInitialize','AppxPackage',
        'ProjectReference','PackageReference','EnableNativePackageReferenceSupport','Import',
        'ApplicationDefinition','Page','Midl','ClCompile','ClInclude','WarningLevel','RuntimeLibrary'
    )
    $rows = @(foreach ($node in $root.SelectNodes('.//*')) {
        if ($node.LocalName -notin $names -or $node.NamespaceURI -ne $root.NamespaceURI) { continue }
        $context = @()
        $ignored = $false
        for ($current=$node; $current -ne $root; $current=$current.ParentNode) {
            if ($current.LocalName -in @('Target','ProjectExtensions','UsingTask')) { $ignored=$true; break }
            $part = $current.LocalName
            foreach ($attr in 'Label','Include','Update','Remove','Condition') {
                if ($current.HasAttribute($attr)) { $part += " $attr=" + $current.GetAttribute($attr) }
            }
            $context = @($part) + $context
        }
        if ($ignored) { continue }
        $value = ''
        if ($node.LocalName -eq 'Import') { $value = $node.GetAttribute('Project') }
        elseif (!$node.SelectSingleNode('./*')) { $value = $node.InnerText.Trim() }
        $metadata = [ordered]@{}
        foreach ($key in 'Version','VersionOverride','DependentUpon','ExcludedFromBuild') {
            if ($node.HasAttribute($key)) { $metadata[$key] = $node.GetAttribute($key) }
        }
        $children = @(foreach ($child in $node.SelectNodes('./*')) {
            if ($child.LocalName -in @('Version','VersionOverride','DependentUpon','ExcludedFromBuild')) {
                [ordered]@{ Name=$child.LocalName; Value=$child.InnerText.Trim(); Condition=$child.GetAttribute('Condition') }
            }
        })
        [ordered]@{ Name=$node.LocalName; Context=$context; Value=$value; Attributes=$metadata; Metadata=$children }
    })
    [ordered]@{
        Project=$item.FullName
        Evaluated=$false
        Next='Inspect active imports, package versions and effective per-file compiler commands in a trusted build.'
        Declarations=$rows
    } | ConvertTo-Json -Depth 9
} catch {
    Stop-ProjectInspection 3 ("Cannot read project. Check the path, permissions, XML, 16 Mi-character limit and prohibited DTDs. " + $_.Exception.Message)
}
exit 0
