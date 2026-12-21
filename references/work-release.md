# Release preparation

**Use** for packaging, deployment, runtime selection or shipping validation. Inspect the revision, supported OS/CPU matrix, package identity, actual runtime distribution, installation and recovery paths, dependencies and build authority. Read [build](msbuild.md) BUILD-101, BUILD-102 and BUILD-105–109, [testing](testing-and-diagnostics.md) TEST-101–103 and DIAG-101–102.

1. Follow [build inspection](work-project.md#modify-msbuild-or-dependencies) in a clean workspace for each required profile. Confirm tools, architecture, CRT, Release optimization, warnings, symbols, manifests and staged payloads. Run tests explicitly with assertions disabled and use supported analysis configurations.
2. For framework-dependent full MSIX verify manifest dependency resolution. For framework-dependent unpackaged apps verify provisioning and startup initialization. External-location deployment depends on its actual manifest. For self-contained deployment verify app-local activation, additional feature dependencies and servicing. Check third-party DLLs independently.
3. Verify the exact artifact using authorized disposable targets. Check installation, startup, meaningful interaction, updates over previous data, supported recovery, close and removal. Test absent prerequisites. Preserve artifact hash, toolchain inputs and matching private symbols. Protect logs. Follow project authorization for signing and distribution.

**Finish** with per-profile outcomes and unresolved risks. A debugger launch is insufficient evidence of installation. Keep unmet mandatory gates and untested required targets visible. Release preparation alone authorizes no publication.
