param([Parameter(Mandatory=$true)][string]$BackupDir)
$ErrorActionPreference='Stop'
if(Get-Process vodka,game_scarlett_master -ErrorAction SilentlyContinue){throw 'Close Vodka and the game first.'}
$backup=(Resolve-Path -LiteralPath $BackupDir).Path
$m=Get-Content -LiteralPath (Join-Path $backup 'manifest.json') -Raw | ConvertFrom-Json
$root=(Resolve-Path -LiteralPath $m.VodkaDir).Path
$target=Join-Path $root 'mods\ProtocolBurnout.dll'
$config=Join-Path $root 'mods\gta6_wheel.ini'
if($target -ne $m.Target -or $config -ne $m.Config){throw 'Backup target does not match the installation.'}
if($m.HadConfig){Copy-Item -LiteralPath (Join-Path $backup 'gta6_wheel.ini') -Destination $config -Force}else{if(Test-Path -LiteralPath $config){Remove-Item -LiteralPath $config -Force}}
if($m.HadTarget){Copy-Item -LiteralPath (Join-Path $backup 'ProtocolBurnout.dll') -Destination $target -Force}else{if(Test-Path -LiteralPath $target){Remove-Item -LiteralPath $target -Force}}
foreach($file in $m.Disabled){
 if(!$file.Original.StartsWith((Join-Path $root 'mods\'),[StringComparison]::OrdinalIgnoreCase)){throw 'Restore path is outside mods.'}
 if(Test-Path -LiteralPath $file.Backup){Copy-Item -LiteralPath $file.Backup -Destination $file.Original -Force}
}
Write-Output 'Previous wheel module activation and settings restored.'
