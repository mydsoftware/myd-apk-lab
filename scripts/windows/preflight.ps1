Write-Host "MYD APK Lab Windows preflight"
$os = Get-CimInstance Win32_OperatingSystem
$pc = Get-CimInstance Win32_ComputerSystem
"OS=$($os.Caption)"
"Version=$($os.Version)"
"Architecture=$($os.OSArchitecture)"
"RAM_GB=$([math]::Round($pc.TotalPhysicalMemory / 1GB, 2))"
foreach ($n in @("java","jadx","apktool","adb","sdkmanager","apksigner","zipalign","docker","git")) {
  $c = Get-Command $n -ErrorAction SilentlyContinue
  if ($c) { "$n=$($c.Source)" } else { "$n=NOT_FOUND" }
}
"ANDROID_HOME=$env:ANDROID_HOME"
"ANDROID_SDK_ROOT=$env:ANDROID_SDK_ROOT"
if (Get-Command java -ErrorAction SilentlyContinue) { java -version 2>&1 }
if (Get-Command adb -ErrorAction SilentlyContinue) { adb devices -l }
if (Get-Command docker -ErrorAction SilentlyContinue) { docker --version }
