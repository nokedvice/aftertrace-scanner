<#
  Checks that a downloaded atrace.exe is the published version. It does not run the program.
  Usage:  powershell -ExecutionPolicy Bypass -File verify.ps1 C:\Users\me\Downloads\atrace.exe
#>
param([Parameter(Mandatory)][string]$Path, [string]$Sums)
$ErrorActionPreference = 'Stop'
if (-not $Sums) { $Sums = Join-Path $PSScriptRoot 'SHA256SUMS' }
$b = [IO.File]::ReadAllBytes((Resolve-Path -LiteralPath $Path).ProviderPath); $end = $b.Length
# The panel appends its own address and the window language to the end of the file: [json][4 byte length]["ATRACE01"]
if ($b.Length -gt 12 -and [Text.Encoding]::ASCII.GetString($b, $b.Length - 8, 8) -eq 'ATRACE01') {
  $len = [BitConverter]::ToInt32($b, $b.Length - 12)
  if ($len -gt 0 -and $len -lt 4096 -and $len + 12 -lt $b.Length) { $end = $b.Length - 12 - $len; 'Appended settings: ' + [Text.Encoding]::UTF8.GetString($b, $end, $len) }
}
$sha = [Security.Cryptography.SHA256]::Create(); $got = -join ($sha.ComputeHash($b, 0, $end) | ForEach-Object { $_.ToString('x2') })
$want = ((Get-Content -LiteralPath $Sums -Raw).Trim() -split '\s+')[0]
"Program:   $got"; "Published: $want"
if ($got -eq $want) { 'OK: this is the published version, nobody changed it.'; exit 0 }
'DIFFERENT: this is not the published version. It may be older, newer or modified. Do not run it if you are unsure.'; exit 1
