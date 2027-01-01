# Nettoyage des doublons Concat - Corbeille uniquement, confirmation requise.
$ErrorActionPreference = 'Continue'
Add-Type -AssemblyName Microsoft.VisualBasic
$Downloads = Join-Path $env:USERPROFILE 'Downloads'

# Doublons numerotes (1), (2)... et archives Concat, uniquement dans Telechargements
$targets = Get-ChildItem -Path $Downloads -File -ErrorAction SilentlyContinue |
    Where-Object {
        $_.Name -match '^Concat.*\(\d+\)' -or
        ($_.Name -like 'Concat*' -and $_.Extension -in '.zip', '.rar', '.7z')
    }

if (-not $targets) {
    Write-Host "Aucun doublon ni archive Concat trouve dans $Downloads" -ForegroundColor Green
    Read-Host "Entree pour fermer"
    exit
}

Write-Host "=== Ces fichiers iront dans la Corbeille (recuperables) ===" -ForegroundColor Yellow
foreach ($f in $targets) {
    Write-Host ("  {0}  ({1:N1} Mo)" -f $f.Name, ($f.Length / 1MB))
}
Write-Host ""
Write-Host "L'installateur principal sans (1) n'est PAS touche."

$answer = Read-Host "`nTape OUI pour envoyer ces fichiers dans la Corbeille"
if ($answer -ne 'OUI') {
    Write-Host "Annule. Rien n'a ete supprime."
    Read-Host "Entree pour fermer"
    exit
}

foreach ($f in $targets) {
    [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile(
        $f.FullName,
        [Microsoft.VisualBasic.FileIO.UIOption]::OnlyErrorDialogs,
        [Microsoft.VisualBasic.FileIO.RecycleOption]::SendToRecycleBin)
    Write-Host "Corbeille : $($f.Name)"
}
Write-Host "Termine. Tu peux restaurer depuis la Corbeille si besoin." -ForegroundColor Green
Read-Host "Entree pour fermer"
