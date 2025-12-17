# Establece JAVA_HOME y PATH a nivel Machine para JDK21
$folder = 'C:\Users\GENERATION 12TH\\.jdk\\jdk-21'
if(-not (Test-Path $folder)) { Write-Error "JDK folder no encontrado: $folder"; exit 2 }
Write-Host "Configurando JAVA_HOME Machine a: $folder"
[Environment]::SetEnvironmentVariable('JAVA_HOME',$folder,'Machine')
$old = [Environment]::GetEnvironmentVariable('Path','Machine')
if($old -notlike "*$($folder)\\bin*") { [Environment]::SetEnvironmentVariable('Path', "$($folder)\\bin;$old", 'Machine') }
Write-Host 'Variables de entorno de máquina actualizadas.'
# Mostrar valores actuales
Write-Host 'JAVA_HOME (Machine):' ([Environment]::GetEnvironmentVariable('JAVA_HOME','Machine'))
Write-Host 'Verificando java -version en esta sesión (puede necesitar reinicio de sesión):'
java -version
