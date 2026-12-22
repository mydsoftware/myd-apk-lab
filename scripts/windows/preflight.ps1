Write-Host "MYD APK Lab Windows preflight"
$ErrorActionPreference = "Continue"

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

# Use cmd.exe to capture Java's stderr as plain text; PowerShell 5.1
# otherwise formats the expected "java -version" output as NativeCommandError.
if (Get-Command java -ErrorAction SilentlyContinue) {
  "JAVA_VERSION_BEGIN"
  cmd.exe /d /c "java -version 2>&1"
  "JAVA_VERSION_END"
}

if (Get-Command adb -ErrorAction SilentlyContinue) {
  "ADB_DEVICES_BEGIN"
  adb devices -l
  "ADB_DEVICES_END"
}

if (Get-Command docker -ErrorAction SilentlyContinue) {
  docker --version
}
