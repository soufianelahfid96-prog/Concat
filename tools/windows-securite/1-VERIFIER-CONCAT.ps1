# Verification Concat - lecture seule, ne telecharge et n'installe rien.
$ErrorActionPreference = 'Continue'
$Downloads = Join-Path $env:USERPROFILE 'Downloads'
$OfficialSha256 = 'E7B16414EAAF921EFC9AB7F6F456DADA669DE3B36F5870029B95F7E75291315' # Concat-0.2.15-windows-x86_64-setup.exe officiel

Write-Host "=== Fichiers Concat dans Telechargements ===" -ForegroundColor Cyan
$files = Get-ChildItem -Path $Downloads -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -like 'Concat*' }

if (-not $files) {
    Write-Host "Aucun fichier Concat trouve dans $Downloads"
    Read-Host "Entree pour fermer"
    exit
}

foreach ($f in $files) {
    Write-Host ""
    Write-Host $f.Name -ForegroundColor Yellow
    Write-Host ("  Taille   : {0:N1} Mo" -f ($f.Length / 1MB))
    Write-Host ("  Modifie  : {0}" -f $f.LastWriteTime)
    if ($f.Extension -in '.exe', '.msi') {
        $sig = Get-AuthenticodeSignature -FilePath $f.FullName
        Write-Host ("  Signature: {0}" -f $sig.Status)
        if ($sig.SignerCertificate) {
            Write-Host ("  Editeur  : {0}" -f $sig.SignerCertificate.Subject)
        } else {
            Write-Host "  Editeur  : aucun (Unknown publisher)"
        }
    }
    $hash = Get-FileHash -Path $f.FullName -Algorithm SHA256
    Write-Host ("  SHA256   : {0}" -f $hash.Hash)
    if ($f.Name -like 'Concat-0.2.15-windows-x86_64-setup*') {
        if ($hash.Hash -eq $OfficialSha256) { Write-Host "  VERDICT  : OFFICIEL - hash identique a la Release" -ForegroundColor Green }
        else { Write-Host "  VERDICT  : SUSPECT - hash different, ne lance pas ce fichier" -ForegroundColor Red }
    }
}

Write-Host ""
Write-Host "Compare le SHA256 ci-dessus avec celui de la page officielle :" -ForegroundColor Cyan
Write-Host "https://github.com/jub0t/Concat  (Releases, version 0.2.15)"
Write-Host "Different = ne lance pas le fichier."

$answer = Read-Host "`nScanner ces fichiers avec Microsoft Defender ? (OUI/non)"
if ($answer -eq 'OUI') {
    foreach ($f in $files) {
        Write-Host "Scan Defender : $($f.Name)"
        Start-MpScan -ScanType CustomScan -ScanPath $f.FullName
    }
    Write-Host "Scan termine. Ouvre Securite Windows > Protection contre les virus"
    Write-Host "pour voir le resultat detaille."
}

Read-Host "`nEntree pour fermer"
