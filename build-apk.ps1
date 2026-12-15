$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$androidDir = Join-Path $root 'android'
$buildDir = Join-Path $androidDir 'build'
$assetsDir = Join-Path $buildDir 'assets'
$resCompiled = Join-Path $buildDir 'res.zip'
$genDir = Join-Path $buildDir 'gen'
$objDir = Join-Path $buildDir 'obj'
$dexDir = Join-Path $buildDir 'dex'

$bt = 'C:\Android\build-tools\34.0.0'
$androidJar = 'C:\Android\platforms\android-34\android.jar'
$aapt2 = Join-Path $bt 'aapt2.exe'
$d8 = Join-Path $bt 'd8.bat'
$zipalign = Join-Path $bt 'zipalign.exe'
$apksigner = Join-Path $bt 'apksigner.bat'

$iconDir = Join-Path $androidDir 'res\mipmap-xxxhdpi'
$iconPath = Join-Path $iconDir 'ic_launcher.png'
if (-not (Test-Path $iconPath)) {
    New-Item -ItemType Directory -Force $iconDir | Out-Null
    Copy-Item (Join-Path $root 'images\artifacts\502.png') $iconPath
}

if (Test-Path $buildDir) { Remove-Item -Recurse -Force $buildDir }
New-Item -ItemType Directory -Force $assetsDir, $genDir, $objDir, $dexDir | Out-Null

# Stage web assets
Copy-Item (Join-Path $root 'index.html') $assetsDir
Copy-Item (Join-Path $root 'data.js') $assetsDir
Copy-Item -Recurse (Join-Path $root 'images') (Join-Path $assetsDir 'images')

# 1. Compile Android resources
& $aapt2 compile --dir (Join-Path $androidDir 'res') -o $resCompiled
if ($LASTEXITCODE -ne 0) { throw "aapt2 compile failed" }

# 2. Link resources + assets into base APK
$unalignedApk = Join-Path $buildDir 'app-unaligned.apk'
& $aapt2 link `
    -o $unalignedApk `
    -I $androidJar `
    --manifest (Join-Path $androidDir 'AndroidManifest.xml') `
    --java $genDir `
    -A $assetsDir `
    $resCompiled
if ($LASTEXITCODE -ne 0) { throw "aapt2 link failed" }

# 3. Compile Java sources
$javaFiles = @(Get-ChildItem -Recurse -Filter '*.java' $genDir, (Join-Path $androidDir 'src') | ForEach-Object FullName)
& javac -source 1.8 -target 1.8 -bootclasspath $androidJar -d $objDir @javaFiles
if ($LASTEXITCODE -ne 0) { throw "javac failed" }

# 4. Convert .class to classes.dex
$classFiles = @(Get-ChildItem -Recurse -Filter '*.class' $objDir | ForEach-Object FullName)
& $d8 --min-api 21 --lib $androidJar --output $dexDir @classFiles
if ($LASTEXITCODE -ne 0) { throw "d8 failed" }

# 5. Add classes.dex to APK (using jar uf)
Push-Location $dexDir
& jar uf $unalignedApk classes.dex
if ($LASTEXITCODE -ne 0) { Pop-Location; throw "jar uf failed" }
Pop-Location

# 6. Zipalign
$alignedApk = Join-Path $buildDir 'app-aligned.apk'
& $zipalign -f -p 4 $unalignedApk $alignedApk
if ($LASTEXITCODE -ne 0) { throw "zipalign failed" }

# 7. Sign with debug keystore
$keystore = Join-Path $androidDir 'debug.keystore'
if (-not (Test-Path $keystore)) {
    & keytool -genkeypair -v -keystore $keystore -storepass android -alias androiddebugkey -keypass android -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Android Debug,O=Android,C=US" | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "keytool failed" }
}

$finalApk = Join-Path $root 'kings-raid-guide.apk'
& $apksigner sign --ks $keystore --ks-pass pass:android --ks-key-alias androiddebugkey --key-pass pass:android --out $finalApk $alignedApk
if ($LASTEXITCODE -ne 0) { throw "apksigner failed" }

Write-Host "APK built: $finalApk ($('{0:N2}' -f ((Get-Item $finalApk).Length / 1MB)) MB)"
