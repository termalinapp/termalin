$ErrorActionPreference = 'Stop'

# The download address and the checksum are filled in by
# .github/workflows/chocolatey.yml from the release this version belongs to.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = '__URL__'
  checksum64     = '__SHA256__'
  checksumType64 = 'sha256'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
  softwareName   = 'Termalin'
}

Install-ChocolateyPackage @packageArgs
