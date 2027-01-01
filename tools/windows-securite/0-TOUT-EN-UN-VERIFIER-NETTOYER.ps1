# Concat - verification + nettoyage des fichiers suspects (Telechargements)
# Ne telecharge rien, n'installe rien. Suppression = Corbeille, apres OUI.
$ErrorActionPreference = 'Continue'
Add-Type -AssemblyName Microsoft.VisualBasic
$Downloads = Join-Path $env:USERPROFILE 'Downloads'
$OfficialSha256 = 'E7B16414EAAF921EFC9AB7F6F456DADA669DE3B36F5870029B95F7E75291315' # Concat-0.2.15-windows-x86_64-setup.exe officiel
$report = Join-Path $env:USERPROFILE 'Desktop\rapport-concat.txt'
$lines = @()

function Log($text) {
    Write-Host $text
    $script:lines += $text
}

Log "=== RAPPORT CONCAT - $(Get-Date -Format 'yyyy-MM-dd HH:mm') ==="
Log ""

$concat = Get-ChildItem -Path $Downloads -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -like 'Concat*' }

if (-not $concat) {
    Log "Aucun fichier Concat dans Telechargements."
} else {
    foreach ($f in $concat) {
        Log $f.Name
        Log ("  Taille : {0:N1} Mo - Modifie : {1}" -f ($f.Length/1MB), $f.LastWriteTime)
        if ($f.Extension -in '.exe','.msi') {
            $sig = Get-AuthenticodeSignature -FilePath $f.FullName
            Log ("  Signature : {0}" -f $sig.Status)
        }
        $hash = Get-FileHash -Path $f.FullName -Algorithm SHA256
        Log ("  SHA256 : {0}" -f $hash.Hash)
        if ($f.Name -like 'Concat-0.2.15-windows-x86_64-setup*') {
            if ($hash.Hash -eq $OfficialSha256) { Log "  VERDICT : OFFICIEL - hash identique a la Release" }
            else { Log "  VERDICT : SUSPECT - hash different, ne lance pas ce fichier" }
        }
        Log ""
    }
    Log "Compare le SHA256 avec la Release officielle :"
    Log "https://github.com/jub0t/Concat (Releases, 0.2.15)"
    Log "Different = fichier suspect, ne le lance pas."
}

# Fichiers suspects : doublons Concat, archives Concat,
# double extension (ex: video.mp4.exe) dans Telechargements
$suspects = Get-ChildItem -Path $Downloads -File -ErrorAction SilentlyContinue |
    Where-Object {
        $_.Name -match '^Concat.*\(\d+\)' -or
        ($_.Name -like 'Concat*' -and $_.Extension -in '.zip','.rar','.7z') -or
        $_.Name -match '\.(mp4|pdf|jpg|png|doc|docx)\.(exe|scr|bat|ps1|vbs|js)$'
    }

Log ""
if (-not $suspects) {
    Log "Aucun fichier suspect trouve."
} else {
    Log "=== FICHIERS SUSPECTS (iront dans la Corbeille si tu tapes OUI) ==="
    foreach ($f in $suspects) { Log ("  {0}" -f $f.Name) }
}

$lines | Set-Content -Path $report -Encoding UTF8
Write-Host ""
Write-Host "Rapport enregistre sur le Bureau : rapport-concat.txt" -ForegroundColor Cyan

$scan = Read-Host "Scanner les fichiers Concat avec Microsoft Defender ? (OUI/non)"
if ($scan -eq 'OUI' -and $concat) {
    foreach ($f in $concat) {
        Write-Host "Scan : $($f.Name)"
        Start-MpScan -ScanType CustomScan -ScanPath $f.FullName
    }
    Write-Host "Scan termine. Resultat dans Securite Windows."
}

if ($suspects) {
    $answer = Read-Host "Tape OUI pour envoyer les fichiers suspects dans la Corbeille"
    if ($answer -eq 'OUI') {
        foreach ($f in $suspects) {
            [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile(
                $f.FullName,
                [Microsoft.VisualBasic.FileIO.UIOption]::OnlyErrorDialogs,
                [Microsoft.VisualBasic.FileIO.RecycleOption]::SendToRecycleBin)
            Write-Host "Corbeille : $($f.Name)"
        }
        Write-Host "Nettoyage termine. Recuperable depuis la Corbeille." -ForegroundColor Green
    } else {
        Write-Host "Rien supprime."
    }
}

Read-Host "Entree pour fermer"
