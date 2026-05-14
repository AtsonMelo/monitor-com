#requires -Version 5.1
$ErrorActionPreference = 'SilentlyContinue'

function Get-ComPortsClean {
    $raw = Get-PnpDevice -Class Ports |
        Where-Object { $_.FriendlyName -match '\(COM\d+\)' }

    $items = foreach ($p in $raw) {
        if ($p.FriendlyName -match '\((COM\d+)\)') {
            [PSCustomObject]@{
                COM          = $matches[1]
                Status       = [string]$p.Status
                FriendlyName = [string]$p.FriendlyName
                Rank         = if ($p.Status -eq 'OK') { 0 } else { 1 }
            }
        }
    }

    $dedup = $items |
        Group-Object COM |
        ForEach-Object {
            $_.Group | Sort-Object Rank, FriendlyName | Select-Object -First 1
        } |
        Sort-Object { [int]($_.COM -replace 'COM','') }

    return @($dedup)
}

$previousOk = @()
$lastAddedOk = $null
$lastAddedAt = $null

while ($true) {
    $current = @(Get-ComPortsClean)
    $currentOk = @($current | Where-Object { $_.Status -eq 'OK' })

    $previousOkNames = @($previousOk.COM)
    $addedOk = @($currentOk | Where-Object { $_.COM -notin $previousOkNames })

    if ($addedOk) {
        $lastAddedOk = $addedOk | Select-Object -Last 1
        $lastAddedAt = Get-Date
    }

    Clear-Host
    Write-Host "MONITOR COM" -ForegroundColor Cyan
    Write-Host ((Get-Date).ToString("dd/MM/yyyy HH:mm:ss"))
    Write-Host ""

    if ($lastAddedOk) {
        Write-Host ("Ultima COM conectada nesta sessao: {0}" -f $lastAddedOk.COM) -ForegroundColor Green
        Write-Host $lastAddedOk.FriendlyName
        Write-Host ("Detectada em: " + $lastAddedAt.ToString("dd/MM/yyyy HH:mm:ss"))
    } else {
        Write-Host "Ultima COM conectada nesta sessao: nenhuma ainda" -ForegroundColor Yellow
    }

    Write-Host ""
    Write-Host "COMs ativas agora:" -ForegroundColor Cyan

    if ($currentOk) {
        $currentOk | Select-Object COM, FriendlyName | Format-Table -AutoSize
    } else {
        Write-Host "Nenhuma COM ativa detectada."
    }

    Write-Host ""
    Write-Host "Obs.: portas Unknown e duplicadas foram ocultadas." -ForegroundColor DarkGray
    Write-Host "Sair: Ctrl + C" -ForegroundColor DarkGray

    $previousOk = $currentOk
    Start-Sleep -Seconds 1
}
