param([string]$VodkaDir='E:\vodka-win64')
$ErrorActionPreference='Stop'
if(Get-Process vodka,game_scarlett_master -ErrorAction SilentlyContinue){throw 'Close Vodka and the game first.'}
$root=(Resolve-Path -LiteralPath $VodkaDir).Path
if(!(Test-Path -LiteralPath (Join-Path $root 'vodka.exe'))){throw 'Vodka installation not found.'}
$mods=Join-Path $root 'mods'
New-Item -ItemType Directory -Force $mods | Out-Null
$target=Join-Path $mods 'ProtocolBurnout.dll'
$config=Join-Path $mods 'gta6_wheel.ini'
$source=Join-Path $PSScriptRoot 'ProtocolBurnout.dll'
$expected=((Get-Content -LiteralPath (Join-Path $PSScriptRoot 'SHA256.txt') -First 1)-split '\s+')[0]
if((Get-FileHash -LiteralPath $source).Hash -ne $expected){throw 'Package verification failed.'}
$backup=Join-Path $root ('FBX-backups\Protocol-Burnout-'+(Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
New-Item -ItemType Directory -Path $backup -Force | Out-Null
$hadTarget=Test-Path -LiteralPath $target
$hadConfig=Test-Path -LiteralPath $config
$configHash=if($hadConfig){(Get-FileHash -LiteralPath $config).Hash}else{$null}
foreach($name in @('ProtocolBurnout.dll','gta6_wheel.ini','gta6_wheel.dll.disabled','WheelBridge.ini')){
 $file=Join-Path $mods $name
 if(Test-Path -LiteralPath $file){
  $copy=Join-Path $backup $name;Copy-Item -LiteralPath $file -Destination $copy
  if((Get-FileHash -LiteralPath $file).Hash -ne (Get-FileHash -LiteralPath $copy).Hash){throw 'Backup verification failed.'}
 }
}
$disabled=@()
foreach($relative in @('gta6_wheel.dll','WheelBridge.asi','MozaWheelBridge.asi','plugins\WheelBridge.asi','plugins\MozaWheelBridge.asi')){
 $file=Join-Path $mods $relative
 if(Test-Path -LiteralPath $file){$disabled+=@{Original=$file;Backup=(Join-Path $backup ($relative.Replace('\','-')))}}
}
$m=@{VodkaDir=$root;Target=$target;Config=$config;HadTarget=$hadTarget;HadConfig=$hadConfig;Disabled=$disabled;DllSHA256=$expected;IniSHA256=$configHash}
$m|ConvertTo-Json -Depth 5|Set-Content -LiteralPath (Join-Path $backup 'manifest.json') -Encoding utf8
try {
 foreach($file in $disabled){Move-Item -LiteralPath $file.Original -Destination $file.Backup}
 Copy-Item -LiteralPath $source -Destination $target -Force
 if((Get-FileHash -LiteralPath $target).Hash -ne $expected){throw 'Installed DLL verification failed.'}
 if($hadConfig -and (Get-FileHash -LiteralPath $config).Hash -ne $configHash){throw 'Configuration changed during installation.'}
 if(!$hadConfig){Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'Default-Settings.ini') -Destination $config}
 if($hadConfig){
  $text=[IO.File]::ReadAllText($config)
  $updated=[regex]::Replace($text,'(?im)^(\s*menu_key\s*=\s*)[^\r\n#;]*',('${1}F9'))
  if($updated -notmatch '(?im)^\s*menu_key\s*='){$updated+="`r`nmenu_key = F9`r`n"}
  $aliases=@{off='medium';sport='max';drift='soft';city='soft';muscle='hard';supercar='hard';rally='medium';suv='hard'}
  $updated=[regex]::Replace($updated,'(?im)^(\s*feel_preset\s*=\s*)(off|sport|drift|city|muscle|supercar|rally|suv)(\s*(?:[#;][^\r\n]*)?)$',{
   param($match) $match.Groups[1].Value+$aliases[$match.Groups[2].Value.ToLowerInvariant()]+$match.Groups[3].Value
  })
  # Merge historical separate roof actions into one maintained assignment.
  if($updated -notmatch '(?im)^\s*roof_toggle\s*='){
   $readRoofValue={param($key)
    $roofMatches=[regex]::Matches($updated,('(?im)^\s*'+[regex]::Escape($key)+'\s*=\s*(\d+)'))
    if($roofMatches.Count){return [int]$roofMatches[$roofMatches.Count-1].Groups[1].Value}
    return $null
   }
   $oldOpen=& $readRoofValue 'roof_open';$oldClose=& $readRoofValue 'roof_close'
   if($null -ne $oldOpen -or $null -ne $oldClose){
    $which=if($oldOpen -gt 0){'roof_open'}elseif($oldClose -gt 0){'roof_close'}else{'roof_open'}
    $button=& $readRoofValue $which;$onWheel=& $readRoofValue ($which+'_on_wheel')
    if($null -eq $button){$button=0};if($null -eq $onWheel){$onWheel=0}
    $updated+="`r`nroof_toggle = $button`r`nroof_toggle_on_wheel = $onWheel`r`n"
   }
  }
  [IO.File]::WriteAllText($config,$updated,[Text.UTF8Encoding]::new($false))
 }
} catch {
 if($hadConfig){Copy-Item -LiteralPath (Join-Path $backup 'gta6_wheel.ini') -Destination $config -Force}
 if($hadTarget){Copy-Item -LiteralPath (Join-Path $backup 'ProtocolBurnout.dll') -Destination $target -Force}else{if(Test-Path -LiteralPath $target){Remove-Item -LiteralPath $target -Force}}
 foreach($file in $disabled){if(Test-Path -LiteralPath $file.Backup){Move-Item -LiteralPath $file.Backup -Destination $file.Original -Force}}
 throw
}
Write-Output 'Installed Protocol: Burnout - FFB Wheel Control'
Write-Output "Module: $target"
Write-Output "Backup: $backup"
Write-Output 'Controls and calibration preserved. Menu: F9 or RB/R1 + D-pad Down. Legacy force and roof assignments migrated.'
