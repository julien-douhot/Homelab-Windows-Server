<#
.SYNOPSIS
    Récupère les informations système d'un ordinateur distant.
.PARAMETER ComputerName
    Le nom de l'ordinateur à interroger.
#>

param (
    [Parameter(Mandatory=$true)]
    [string]$ComputerName
)

Write-Host "Récupération des informations pour $ComputerName..." -ForegroundColor Cyan

try {
    $OS = Get-CimInstance -ClassName Win32_OperatingSystem -ComputerName $ComputerName -ErrorAction Stop
    $Disk = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType=3" -ComputerName $ComputerName
    $IP = (Get-NetIPAddress -AddressFamily IPv4 -ComputerName $ComputerName | Where-Object { $_.IPAddress -notlike "127.*" }).IPAddress

    Write-Host "`n--- Informations Système pour $ComputerName ---" -ForegroundColor Yellow
    Write-Host "Système : $($OS.Caption) (Version: $($OS.Version))"
    Write-Host "Adresse IP : $IP"
    Write-Host "Uptime : $((Get-Date) - $OS.LastBootUpTime)"
    Write-Host "`n--- Espace Disque ---" -ForegroundColor Yellow
    foreach ($d in $Disk) {
        $FreeSpaceGB = [math]::Round($d.FreeSpace / 1GB, 2)
        $TotalSpaceGB = [math]::Round($d.Size / 1GB, 2)
        Write-Host "Lecteur $($d.DeviceID) : $FreeSpaceGB Go libres sur $TotalSpaceGB Go"
    }
}
catch {
    Write-Host "Erreur de communication avec $ComputerName. Vérifiez le pare-feu ou WinRM." -ForegroundColor Red
}
