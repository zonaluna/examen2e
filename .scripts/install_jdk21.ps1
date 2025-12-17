$dest='C:\Users\GENERATION 12TH\\.jdk'
if(-not (Test-Path $dest)) { New-Item -ItemType Directory -Path $dest | Out-Null }
$zip='C:\Users\GENERATION 12TH\\jdk21.zip'
$uri='https://github.com/adoptium/temurin21-binaries/releases/latest/download/OpenJDK21U-jdk_x64_windows_hotspot.zip'
Write-Host "Descargando: $uri"
Invoke-WebRequest -Uri $uri -OutFile $zip -UseBasicParsing
Write-Host "Extrayendo a $dest"
Expand-Archive -Path $zip -DestinationPath $dest -Force
Remove-Item $zip -Force
$folder=(Get-ChildItem $dest | Where-Object {$_.PSIsContainer} | Select-Object -First 1).FullName
Write-Host "JDK extraído en $folder"
[Environment]::SetEnvironmentVariable('JAVA_HOME',$folder,'User')
$old=[Environment]::GetEnvironmentVariable('Path','User')
if(-not $old) { $old='' }
[Environment]::SetEnvironmentVariable('Path',"$old;$folder\\bin",'User')
Write-Host "JAVA_HOME seteado a $folder"
& java -version
