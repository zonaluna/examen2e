param(
    [string]$zip = "C:\Users\GENERATION 12TH\Downloads\openjdk-21+35_windows-x64_bin.zip",
    [string]$dest = "C:\Users\GENERATION 12TH\\.jdk"
)
if(-not (Test-Path $zip)) { Write-Error "ZIP_NOT_FOUND: $zip"; exit 2 }
if(-not (Test-Path $dest)) { New-Item -ItemType Directory -Path $dest | Out-Null }
Expand-Archive -Path $zip -DestinationPath $dest -Force
$folder = Get-ChildItem $dest | Where-Object {$_.PSIsContainer} | Where-Object { $_.Name -notmatch '(^__MACOSX$|\.DS_Store)' } | Sort-Object Name | Select-Object -First 1
if(-not $folder) { Write-Error "EXTRACT_FAIL"; exit 3 }
$folder = $folder.FullName
[Environment]::SetEnvironmentVariable('JAVA_HOME',$folder,'User')
$old = [Environment]::GetEnvironmentVariable('Path','User')
if(-not $old) { $old = '' }
if($old -notlike "*$($folder)\\bin*") { [Environment]::SetEnvironmentVariable('Path', "$($folder)\\bin;$old", 'User') }
Write-Output "JAVA_HOME set to: $folder"
$env:JAVA_HOME = $folder
$env:Path = "$($folder)\bin;$env:Path"
& java -version
