$ErrorActionPreference = 'Stop'

# The exact name, so that "Termalin Connector" on the same machine is left alone.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  softwareName   = 'Termalin'
  fileType       = 'exe'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
  validExitCodes = @(0)
}

[array]$key = Get-UninstallRegistryKey -SoftwareName $packageArgs['softwareName']

if ($key.Count -eq 1) {
  $packageArgs['file'] = "$($key[0].UninstallString)".Trim('"')
  Uninstall-ChocolateyPackage @packageArgs
} elseif ($key.Count -eq 0) {
  Write-Warning "$($packageArgs['packageName']) has already been uninstalled by other means."
} else {
  Write-Warning "$($key.Count) matches found, nothing was uninstalled:"
  $key | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
}
