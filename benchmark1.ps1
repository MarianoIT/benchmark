param(
    [int]$Requests = 3000,
    [int]$Concurrency = 1
)

$services = @(
    @{ Name = "Assembly Native"; Port = 5509 },
    @{ Name = "C Native"; Port = 5525 }
    @{ Name = "Go Native"; Port = 5503 },
    @{ Name = "Java Native"; Port = 5510 },
    @{ Name = "Java Spring Boot"; Port = 5511 },
    @{ Name = "Java Micronaut"; Port = 5512 },
    @{ Name = "Java Quarkus"; Port = 5513 },
    @{ Name = ".NET Core 9"; Port = 5520 },
    @{ Name = ".NET Core 9 AOT"; Port = 5521 },
    @{ Name = ".NET Core 6"; Port = 5523 },
    @{ Name = "Node.js Native"; Port = 5514 },
    @{ Name = "Node.js Express"; Port = 5502 },
    @{ Name = "Node.js NestJS"; Port = 5515 },
    @{ Name = "PHP Native"; Port = 5516 },
    @{ Name = "PHP Laravel"; Port = 5517 },
    @{ Name = "PHP Symfony"; Port = 5518 },
    @{ Name = "PHP Slim"; Port = 5519 },
    @{ Name = "Python Flask"; Port = 5500 },
    @{ Name = "Python FastAPI"; Port = 5504 },
    @{ Name = "Python Django"; Port = 5505 },
    @{ Name = "Ruby Sinatra"; Port = 5506 },
    @{ Name = "Rust Axum"; Port = 5507 }
)

Write-Host "🚀 Starting Benchmark with $Requests requests, $Concurrency concurrency" -ForegroundColor Green

$results = @()

foreach ($service in $services) {
    $url = "http://localhost:$($service.Port)/hello"
    Write-Host "`n🧪 Testing $($service.Name) at port $($service.Port)..." -ForegroundColor Yellow
    
    try {
        # Run benchmark
        $abOutput = ab -n $Requests -c $Concurrency $url 2>&1
        
        if ($LASTEXITCODE -eq 0) {
            # Parse results
            $rps = ($abOutput | Select-String "Requests per second:\s+(\d+\.\d+)" | ForEach-Object { $_.Matches[0].Groups[1].Value })
            $timePerRequest = ($abOutput | Select-String "Time per request:\s+(\d+\.\d+)" | Select-Object -First 1 | ForEach-Object { $_.Matches[0].Groups[1].Value })
            $transferRate = ($abOutput | Select-String "Transfer rate:\s+(\d+\.\d+)" | ForEach-Object { $_.Matches[0].Groups[1].Value })
            
            $results += [PSCustomObject]@{
                Name = $service.Name
                Port = $service.Port
                RequestsPerSecond = [double]$rps
                TimePerRequest = [double]$timePerRequest
                TransferRate = [double]$transferRate
                Status = "Success"
            }
            
            Write-Host "  ✅ $($service.Name): $rps req/s" -ForegroundColor Green
        }
        else {
            Write-Host "  ❌ $($service.Name): Failed" -ForegroundColor Red
            $results += [PSCustomObject]@{
                Name = $service.Name
                Port = $service.Port
                RequestsPerSecond = 0
                TimePerRequest = 0
                TransferRate = 0
                Status = "Failed"
            }
        }
    }
    catch {
        Write-Host "  ❌ $($service.Name): Error - $_" -ForegroundColor Red
        $results += [PSCustomObject]@{
            Name = $service.Name
            Port = $service.Port
            RequestsPerSecond = 0
            TimePerRequest = 0
            TransferRate = 0
            Status = "Error: $_"
        }
    }
}

# Display results
Write-Host "`n📊 BENCHMARK RESULTS" -ForegroundColor Cyan
Write-Host "=" * 80
$results | Sort-Object RequestsPerSecond -Descending | Format-Table -AutoSize

# Save to JSON
$results | ConvertTo-Json -Depth 3 | Out-File -FilePath "benchmark_results.json" -Encoding UTF8
Write-Host "💾 Results saved to benchmark_results.json" -ForegroundColor Green

Write-Host "`n🏆 TOP 10 PERFORMERS:" -ForegroundColor Yellow
$top10 = $results | Where-Object { $_.Status -eq "Success" } | Sort-Object RequestsPerSecond -Descending | Select-Object -First 10
$top10 | Format-Table Name, RequestsPerSecond, TimePerRequest -AutoSize