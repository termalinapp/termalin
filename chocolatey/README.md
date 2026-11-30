# Chocolatey package

Source of the [`termalin`](https://community.chocolatey.org/packages/termalin) package on Chocolatey.

```powershell
choco install termalin
```

The package holds no binaries. Its install script downloads the Windows installer of one release from this repository's [releases](https://github.com/termalinapp/termalin/releases) and checks its SHA-256 before running it silently.

`termalin.nuspec` and `tools/chocolateyinstall.ps1` are templates: the [workflow](../.github/workflows/chocolatey.yml) fills in the version, the download address and the checksum, installs and uninstalls the result on a clean runner as a check, and pushes it. A new version reaches Chocolatey within a day of a release; each one then waits for Chocolatey's own review.
