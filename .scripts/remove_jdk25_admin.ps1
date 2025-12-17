$path = 'C:\Program Files (x86)\jdk-25.0.1'
Write-Host "Target: $path"
if(-not (Test-Path $path)) { Write-Host "No se encontró $path"; exit 0 }
# Stop Java processes
Get-Process java -ErrorAction SilentlyContinue | Where-Object { $_.Path -like "*$path*" } | Stop-Process -Force -ErrorAction SilentlyContinue
# Take ownership
Write-Host 'Tomando propiedad...'
cmd /c "takeown /F "$path" /R /D Y" | Out-Null
# Grant full control to current user
Write-Host 'Concediendo permisos...'
cmd /c "icacls "$path" /grant %USERNAME%:F /T /C" | Out-Null
# Remove read-only attribute recursively
Write-Host 'Quitando atributos de solo lectura...'
attrib -r -s -h "$path" -Recurse -ErrorAction SilentlyContinue
# Try to remove
Write-Host 'Eliminando carpeta...'
Remove-Item -LiteralPath $path -Recurse -Force -ErrorAction SilentlyContinue
if(-not (Test-Path $path)) { Write-Host 'Eliminación completada.'; exit 0 }
Write-Host 'No se pudo eliminar completamente. Revisa permisos o cierra procesos en uso.'; exit 1
