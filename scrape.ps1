$ErrorActionPreference = 'Continue'
$base = 'https://kingsraid.shodyra.com'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$imgH = Join-Path $root 'images\heroes'; $imgU = Join-Path $root 'images\uw'; $imgA = Join-Path $root 'images\artifacts'
New-Item -ItemType Directory -Force $imgH,$imgU,$imgA | Out-Null

$js = (Invoke-WebRequest -UseBasicParsing "$base/static/js/main.47ea6ccb.chunk.js").Content

# hero id/name/class from JS
$ms = [regex]::Matches($js,'(\d+):Object\.assign\(\{name:"([^"]+)"')
$heroes = @()
for($i=0;$i -lt $ms.Count;$i++){
  $s = $ms[$i].Index; $e = if($i+1 -lt $ms.Count){$ms[$i+1].Index}else{$s+20000}
  $seg = $js.Substring($s,[Math]::Min($e-$s,$js.Length-$s))
  $cls = ([regex]::Match($seg,'class:"(\w+)"')).Groups[1].Value
  $heroes += [ordered]@{ id=[int]$ms[$i].Groups[1].Value; name=$ms[$i].Groups[2].Value; cls=$cls }
}

# artifacts map
$k=$js.IndexOf('"Abyssal Crown":"502"'); $start=$js.LastIndexOf('{',$js.LastIndexOf('":"1"',$k)); $end=$js.IndexOf('}',$k)
$arts = [regex]::Matches($js.Substring($start,$end-$start),'"([^"]+)":"(\d+)"') | % { [ordered]@{ id=[int]$_.Groups[2].Value; name=($_.Groups[1].Value -replace '\\u2019',"'") } }

function Get-File($url,$out){ if(Test-Path $out){return $true}; try{ Invoke-WebRequest -UseBasicParsing $url -OutFile $out -TimeoutSec 30; return $true } catch { return $false } }

foreach($h in $heroes){
  $id=$h.id
  $h.img = if(Get-File "$base/static/images/$id/hero.png" "$imgH\$id.png"){"images/heroes/$id.png"}else{$null}
  $h.uwImg = if(Get-File "$base/static/images/$id/UW.png" "$imgU\$id.png"){"images/uw/$id.png"}else{$null}
  try{
    $d = Invoke-RestMethod "$base/static/json/hero/$id.json" -TimeoutSec 30
    $h.uw = $d.uw.name
    $h.uwDesc = if($d.uw.description){ $d.uw.description[-1] } else { $null }
    $h.uts = @($d.s1.ut.name,$d.s2.ut.name,$d.s3.ut.name,$d.s4.ut.name) | ? { $_ }
  } catch {}
  Start-Sleep -Milliseconds 150
  Write-Host "hero $id $($h.name)"
}
foreach($a in $arts){
  $id=$a.id
  $a.img = if(Get-File "$base/static/images/artifacts/$id.png" "$imgA\$id.png"){"images/artifacts/$id.png"}else{$null}
  try{ $d = Invoke-RestMethod "$base/static/json/artifact/$id.json" -TimeoutSec 30; $a.desc = $d.description[-1] } catch {}
  Start-Sleep -Milliseconds 150
  Write-Host "artifact $id $($a.name)"
}
$out = "window.KR_HEROES = " + ($heroes | ConvertTo-Json -Depth 5 -Compress) + ";`nwindow.KR_ARTIFACTS = " + ($arts | ConvertTo-Json -Depth 5 -Compress) + ";"
[IO.File]::WriteAllText((Join-Path $root 'data.js'), $out, [Text.UTF8Encoding]::new($false))
Write-Host "DONE heroes=$($heroes.Count) artifacts=$($arts.Count)"
