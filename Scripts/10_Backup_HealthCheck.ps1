<#
.SYNOPSIS
    Vérifie l'état de la dernière sauvegarde Windows Server.
.DESCRIPTION
    Interroge l'historique des sauvegardes Windows (Windows Server Backup) et alerte si la dernière sauvegarde a échoué ou date de plus de 24 heures.
#>

Write-Host "Vérification de l'état des sauvegardes..." -ForegroundColor Cyan

try {
    # On vérifie si le module de backup est installé
    $BackupModule = Get-Module -ListAvailable -Name WindowsServerBackup
    if (-not $BackupModule) {
        Write-Host "ALERTE : Le rôle Windows Server Backup n'est pas installé sur ce serveur." -ForegroundColor Red
        Write-Host "Piste de solution : Ouvrez le Gestionnaire de serveur et ajoutez la fonctionnalité 'Sauvegarde Windows Server'." -ForegroundColor Yellow
        return
    }

    # On récupère la dernière sauvegarde
    $LastBackup = Get-WBSummary -ErrorAction Stop

    if ($LastBackup.LastBackupResult -eq "Success") {
        Write-Host "Dernière sauvegarde réussie le : $($LastBackup.LastBackupTime)" -ForegroundColor Green
        
        $TimeSinceLastBackup = (Get-Date) - $LastBackup.LastBackupTime
        if ($TimeSinceLastBackup.TotalHours -gt 24) {
            Write-Host "ATTENTION : La dernière sauvegarde date de plus de 24 heures. Vérifiez la planification." -ForegroundColor Yellow
        }
    }
    else {
        Write-Host "ALERTE CRITIQUE : La dernière sauvegarde a échoué le $($LastBackup.LastBackupTime)." -ForegroundColor Red
        Write-Host "Code d'erreur : $($LastBackup.LastBackupResult)" -ForegroundColor Red
        Write-Host "Pistes de solution :" -ForegroundColor Yellow
        Write-Host "  1. Vérifiez l'espace disque sur le volume de destination."
        Write-Host "  2. Vérifiez que le service 'Sauvegarde Windows Server' est en cours d'exécution."
        Write-Host "  3. Consultez l'Observateur d'événements Windows (Journal 'Application' ou 'Système') pour plus de détails."
    }
}
catch {
    Write-Host "Erreur lors de la récupération des informations de sauvegarde : $_" -ForegroundColor Red
    Write-Host "Piste de solution : Vérifiez que vous exécutez ce script en tant qu'Administrateur." -ForegroundColor Yellow
}
