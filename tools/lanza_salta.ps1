# lanza_salta.ps1 -entrada AF11: UN openMSX (Sony HB-F900) con tools/omsx_salta.tcl; resultado en work/salta_<entrada>/
param([string]$entrada = "AECE", [string]$maquina = "Sony_HB-F900")
$raiz = Split-Path -Parent $PSScriptRoot
Set-Location $raiz
New-Item -ItemType Directory -Force "work/salta_$entrada" | Out-Null
$env:MALAYA_DIR = "work/salta_$entrada"
$env:MALAYA_SALTA = $entrada
$args_ = @("-machine", $maquina, "-cart", "malaya.rom", "-romtype", "ASCII16", "-script", "tools/omsx_salta.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -Wait -WindowStyle Minimized
