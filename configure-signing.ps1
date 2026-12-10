$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$ks = Join-Path $root 'keystore\cuberush-upload.keystore'
if (-not (Test-Path $ks)) { throw "Keystore not found: $ks" }
$storeSecure = Read-Host 'Enter the existing Cube Rush keystore password' -AsSecureString
$keySecure = Read-Host 'Enter the existing Cube Rush key password' -AsSecureString
function ConvertTo-Plain([Security.SecureString]$s) {
  $p = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($s)
  try { [Runtime.InteropServices.Marshal]::PtrToStringBSTR($p) }
  finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($p) }
}
$store = ConvertTo-Plain $storeSecure
$key = ConvertTo-Plain $keySecure
$props = @"
storeFile=keystore/cuberush-upload.keystore
storeType=PKCS12
storePassword=$store
keyAlias=cuberush
keyPassword=$key
"@
Set-Content -Path (Join-Path $root 'keystore.properties') -Value $props -Encoding ASCII
Write-Host 'Signing configuration saved locally. Do not share keystore.properties.' -ForegroundColor Green
