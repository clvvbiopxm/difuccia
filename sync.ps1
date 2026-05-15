# Script per sincronizzare i cambiamenti con GitHub
param (
    [string]$Message = "Update files"
)

$GitPath = "C:\Program Files\Git\cmd\git.exe"

if (!(Test-Path $GitPath)) {
    Write-Error "Git non trovato in $GitPath. Verifica l'installazione."
    return
}

Write-Host "--- Aggiunta file... ---" -ForegroundColor Cyan
& $GitPath add .

Write-Host "--- Commit in corso... ---" -ForegroundColor Cyan
& $GitPath commit -m $Message

Write-Host "--- Caricamento su GitHub (Push)... ---" -ForegroundColor Cyan
& $GitPath push origin main

Write-Host "--- Completato! ---" -ForegroundColor Green
