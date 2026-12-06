# lance linux wsl zeta

Ce guide regroupe les commandes PowerShell permettant de créer le raccourci `zeta` sous Windows pour démarrer directement votre distribution Ubuntu sous WSL.

---

## Méthode 1 : Créer la commande `zeta.cmd` dans le PATH utilisateur (CMD & PowerShell)

Ouvrez **PowerShell** sous Windows (sans droits administrateur requis) et exécutez les commandes suivantes :

### 1. Créer un dossier personnel pour vos scripts
```powershell
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\bin"
```

### 2. Créer le script `zeta.cmd`
* Démarrage standard :
```powershell
Set-Content -Path "$env:USERPROFILE\bin\zeta.cmd" -Value "@echo off`r`nREM lance linux wsl zeta`r`nwsl -d Ubuntu"
```

* *(Optionnel)* Démarrage directement dans votre dossier personnel Linux (`/home/zeta`) :
```powershell
Set-Content -Path "$env:USERPROFILE\bin\zeta.cmd" -Value "@echo off`r`nREM lance linux wsl zeta`r`nwsl -d Ubuntu ~"
```

### 3. Ajouter le dossier au `PATH` de votre utilisateur Windows
```powershell
$path = [Environment]::GetEnvironmentVariable("Path", "User")
if ($path -notlike "*$env:USERPROFILE\bin*") {
    [Environment]::SetEnvironmentVariable("Path", "$path;$env:USERPROFILE\bin", "User")
}
```

### 4. Tester la commande
1. Fermez votre fenêtre PowerShell / CMD actuelle et ouvrez-en une nouvelle.
2. Tapez simplement :
```powershell
zeta
```

---

## Méthode 2 : Alternative via le profil PowerShell (si les fichiers `.cmd` sont bloqués)

Si la politique de sécurité de votre PC de travail bloque l'exécution de scripts externes :

### 1. Ouvrir votre profil PowerShell
```powershell
if (!(Test-Path -Path $PROFILE)) { New-Item -ItemType File -Path $PROFILE -Force }
notepad $PROFILE
```

### 2. Ajouter la fonction suivante dans le fichier et enregistrer
```powershell
# lance linux wsl zeta
function zeta {
    wsl -d Ubuntu ~
}
```

### 3. Recharger le profil et lancer
```powershell
. $PROFILE
zeta
```
