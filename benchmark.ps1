# ====================================================================
# 🚀 BENCHMARK AUTOMATION SCRIPT - Multi-Language Web Framework Test
# ====================================================================
# Automatiza pruebas de rendimiento, medición de recursos y reportes
# Autor: Benchmark Suite 2025
# ====================================================================

param(
    [int]$Requests = 15000,
    [int]$Concurrency = 100,
    $Service = $null
)

$Host.UI.RawUI.BackgroundColor = "Black"
Clear-Host

$services = docker ps -a --filter "name=benchmark-*" --format "{{.Names}}`t{{.Image}}`t{{.Ports}}"
$services = $services | ForEach-Object {
    $parts = $_ -split "`t"
    [PSCustomObject]@{
        name  = $parts[0]
        image = $parts[1]
        host  = (($parts[2] -split "->")[0] -replace "0.0.0.0", "http://localhost") +  "/"
    }
}

$services = @($services) | Sort-Object -Property name

if ($Service) {
    $services = $services | Where-Object { $_.name -eq $Service }
    if ($services.Count -eq 0) {
        Write-Host "❌ Service '$Service' not found." -ForegroundColor Red
        exit 1
    }
}

# Función para mostrar banner

function Show-Banner {
    Write-Host "---  API BENCHMARK ---" -ForegroundColor Cyan
    Write-Host "" -ForegroundColor Cyan
    Write-Host "[i] Testing $($services.Count) implementations" -ForegroundColor Cyan
    Write-Host "[i] Requests: $Requests | Concurrency: $Concurrency" -ForegroundColor Cyan

}

function Get-DockerImageSize {
    param([string]$ImageName)
    
    try {
        $sizeInfo = docker images $ImageName --format "{{.Size}}" 2>$null | Select-Object -First 1
        if ($sizeInfo) {
            return $sizeInfo
        }
        return "N/A"
    }
    catch {
        return "N/A"
    }
}

function Get-ContainerStats {
    param([string]$ContainerName)
    try {
        $stats = docker stats $ContainerName --no-stream --format "table {{.MemUsage}}"
        if ($stats) {
            $lines = $stats -split "`n"
            if ($lines.Length -gt 1) {
                $data = $lines[1] -split " /"
                return @{
                    Memory = $data[0].Trim()
                }
            }
        }
        return @{ Memory = "N/A" }
    }
    catch {
        return @{ Memory = "N/A" }
    }
}

function Invoke-ApacheBenchmark {
    param(
        [string]$Url,
        [int]$Requests,
        [int]$Concurrency
    )
    
    try {
        $result = ab -n $Requests -c $Concurrency -d -q -S $Url 2>&1

        if ($LASTEXITCODE -eq 0) {
            # Parsear resultados de Apache Benchmark
            $requestPerSecond = ($result | Select-String "Requests per second:").ToString() -replace ".*:\s*([0-9]+).*", '$1'
            $timeTakenForTests = (($result | Select-String "Time taken for tests:").ToString() -replace "Time taken for tests:", '').Trim() 
            $failedRequests = ($result | Select-String "Failed requests:").ToString() -replace ".*:\s*([0-9]+).*", '$1'
            
            return @{
                Success = $true
                RequestsPerSecond = $requestPerSecond
                TimeTakenForTests = $timeTakenForTests
                FailedRequests = $failedRequests
            }
        }
        else {
            return @{
                Success = $false
                Error = "Apache Benchmark failed"
            }
        }
    }
    catch {
        return @{
            Success = $false
            Error = $_.Exception.Message
        }
    }
}

# Función principal de benchmark
function Start-Benchmark {
    Show-Banner
    
    $results = @()
    $totalServices = $services.Count
    $currentService = 0
    
    foreach ($service in $services) {
        $currentService++
        $url = $service.host
        
        Write-Host "[$currentService/$totalServices] $($service.name): $url" -ForegroundColor Cyan

        # Benchmark con Apache
        $benchmark = Invoke-ApacheBenchmark -Url $url -Requests $Requests -Concurrency $Concurrency
        
        # Obtener estadísticas del contenedor
        $stats = Get-ContainerStats -ContainerName $service.name
        
        # Obtener tamaño de imagen
        $imageSize = Get-DockerImageSize -ImageName $service.image
        
        $result = [PSCustomObject]@{
            Service = $service.name
            Url = $service.host
            Status = if ($benchmark.Success) { "✅ Pass" } else { "❌ Fail" }
            RequestsPerSecond = if ($benchmark.Success) { $benchmark.RequestsPerSecond } else { 0 }
            TimeTakenForTests = if ($benchmark.Success) { "$($benchmark.TimeTakenForTests)" } else { "N/A" }
            FailedRequests = if ($benchmark.Success) { $benchmark.FailedRequests } else { "N/A" }
            ImageSize = $imageSize
            MemoryUsage = $stats.Memory
            Error = if (-not $benchmark.Success) { $benchmark.Error } else { "" }
        }
        
        if ($benchmark.Success) {
            Write-Host "    $($benchmark.RequestsPerSecond) req/s | $($benchmark.TimeTakenForTests) | Storage $imageSize | Memory $($stats.Memory)" -ForegroundColor Green
        } else {
            Write-Host "    Benchmark failed: $($benchmark.Error)" -ForegroundColor Red
        }
        
        $results += $result
        Write-Host ""
    }
    
    # Generar reporte
    Generate-Report -Results $results

}

# Función para generar reporte
function Generate-Report {
    param($Results)
    
    Write-Host "╔══════════════════════════════════════════════════════════════════════════════════════╗" -ForegroundColor Magenta
    Write-Host "║                                📊 BENCHMARK RESULTS                                  ║" -ForegroundColor Magenta
    Write-Host "╚══════════════════════════════════════════════════════════════════════════════════════╝" -ForegroundColor Magenta
    Write-Host ""
    
    # Tabla principal
    $Results | Format-Table -Property Service, RequestsPerSecond, TimeTakenForTests, ImageSize, MemoryUsage -AutoSize

}

# Punto de entrada principal
$script:benchmarkStartTime = Get-Date

try {
    Start-Benchmark
    Write-Host "🎉 Benchmark completed successfully!" -ForegroundColor Green
}
catch {
    Write-Host "❌ Benchmark failed: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}