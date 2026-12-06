<#
===========================================================================
 SCRIPT DE NETTOYAGE COMPLET PC DE TRAVAIL (WSL + GIT + RACCOURCIS WINDOWS)
===========================================================================
 ÉTAPE 1 (À FAIRE DANS LE TERMINAL UBUNTU AVANT DE LANCER CE SCRIPT) :
   1. Vérifier que tout est sauvegardé sur GitHub :
      cd ~/RiemannAi_Lab && git status && git push
   2. Déconnecter GitHub CLI et effacer les identifiants / projets :
      gh auth logout -h github.com
      rm -f ~/.gitconfig ~/.git-credentials
      rm -rf ~/RiemannAi_Lab ~/ai-engineering-from-scratch ~/.tmux.conf ~/.nanorc

 ÉTAPE 2 (EXÉCUTER CE SCRIPT DANS POWERSHELL WINDOWS) :
   powershell -ExecutionPolicy Bypass -File cleanpc.ps1
===========================================================================
#>

# 1. Supprimer le script zeta.cmd et le dossier bin s'il est vide
$cmdPath = "$env:USERPROFILE\bin\zeta.cmd"
if (Test-Path $cmdPath) {
    Remove-Item -Path $cmdPath -Force
    Write-Host "[OK] zeta.cmd supprimé." -ForegroundColor Green
}
if ((Test-Path "$env:USERPROFILE\bin") -and ((Get-ChildItem "$env:USERPROFILE\bin").Count -eq 0)) {
    Remove-Item -Path "$env:USERPROFILE\bin" -Force
    Write-Host "[OK] Dossier $env:USERPROFILE\bin supprimé." -ForegroundColor Green
}

# 2. Retirer $env:USERPROFILE\bin de la variable d'environnement PATH utilisateur
$binDir = "$env:USERPROFILE\bin"
$currentPath = [Environment]::GetEnvironmentVariable("Path", "User")
if ($currentPath -like "*$binDir*") {
    $newPath = ($currentPath -split ';' | Where-Object { $_ -ne $binDir -and $_ -ne "" }) -join ';'
    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    Write-Host "[OK] Chemin retiré du PATH utilisateur." -ForegroundColor Green
}

# 3. Nettoyer le profil PowerShell ($PROFILE) si la fonction zeta y a été ajoutée
if (Test-Path -Path $PROFILE) {
    $profileContent = Get-Content -Path $PROFILE -Raw
    if ($profileContent -match "function zeta") {
        $cleanedProfile = $profileContent -replace "(?ms)# lance linux wsl zeta\r?\nfunction zeta \{.*?\}", ""
        Set-Content -Path $PROFILE -Value $cleanedProfile.Trim()
        Write-Host "[OK] Fonction zeta retirée de $PROFILE." -ForegroundColor Green
    }
}

# 4. Arrêter WSL et désinstaller complètement la distribution Ubuntu (supprime /home/zeta)
wsl --shutdown
wsl --unregister Ubuntu
Write-Host "[OK] Distribution Ubuntu WSL supprimée." -ForegroundColor Green

Write-Host "`nNettoyage terminé ! Vous pouvez fermer PowerShell." -ForegroundColor Cyan
