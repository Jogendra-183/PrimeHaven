# PrimeHaven - Stop All Services
Write-Host "Stopping all PrimeHaven services..." -ForegroundColor Yellow

$ports = @(8761, 6001, 6002, 6003, 6004, 6005, 6006, 5173)

foreach ($port in $ports) {
    # Check NetTCPConnection
    $conns = Get-NetTCPConnection -LocalPort $port -ErrorAction SilentlyContinue
    if ($conns) {
        $pids = $conns | Select-Object -ExpandProperty OwningProcess -Unique
        foreach ($p in $pids) {
            if ($p -gt 0) {
                Write-Host "Killing process $p on port $port" -ForegroundColor Cyan
                Stop-Process -Id $p -Force -ErrorAction SilentlyContinue
            }
        }
    }

    # Backup netstat check in case Get-NetTCPConnection misses anything
    $netstat = netstat -ano | Select-String ":$port\s"
    foreach ($line in $netstat) {
        $parts = ($line.ToString().Trim() -split '\s+')
        $pidFromNetstat = $parts[-1]
        if ($pidFromNetstat -match '^\d+$' -and [int]$pidFromNetstat -gt 0) {
            Write-Host "Killing process $pidFromNetstat (found via netstat on port $port)" -ForegroundColor Cyan
            Stop-Process -Id ([int]$pidFromNetstat) -Force -ErrorAction SilentlyContinue
        }
    }
}

Write-Host "All PrimeHaven services stopped." -ForegroundColor Green
