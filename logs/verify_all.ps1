$ErrorActionPreference = "Stop"

Write-Host "=== 1. ACTIVE ERROR LOG CHECK ==="
$activeErrLogs = @("auth-err.log","eureka-err.log","frontend-err.log","gateway-err.log","inquiry-err.log","property-err.log","property-6006-err.log","visit-err.log")
foreach ($name in $activeErrLogs) {
    $path = "D:\SQL all exp\project\logs\$name"
    if (Test-Path $path) {
        $len = (Get-Item $path).Length
        Write-Host "$name -> Bytes: $len"
    }
}

Write-Host "`n=== 2. CHECKING EUREKA LOG FOR ERRORS ==="
$eurekaErrors = Select-String -Path "D:\SQL all exp\project\logs\eureka.log" -Pattern "ERROR|Exception" -CaseSensitive:$false
if ($eurekaErrors) {
    Write-Host "Eureka Errors Found:" ($eurekaErrors | Select-Object -Last 5 | Out-String)
} else {
    Write-Host "eureka.log -> 0 ERRORS!"
}

Write-Host "`n=== 3. EUREKA REGISTRY ==="
$eureka = Invoke-RestMethod -Uri "http://localhost:8761/eureka/apps" -Headers @{ Accept = "application/json" }
foreach ($app in $eureka.applications.application) {
    foreach ($inst in $app.instance) {
        Write-Host "$($app.name) -> $($inst.instanceId) | Port: $($inst.port.'$') | Status: $($inst.status)"
    }
}

Write-Host "`n=== 4. AUTH SIGNIN & SIGNUP ==="
$adminRes = Invoke-RestMethod -Uri "http://localhost:6001/user/signin" -Method POST -Body (@{ username = "admin"; password = "admin123" } | ConvertTo-Json) -ContentType "application/json"
Write-Host "Admin Signin -> Code: $($adminRes.code) | Role: $($adminRes.role) | Token: $($null -ne $adminRes.token)"

$headers = @{ Authorization = "Bearer $($adminRes.token)"; Token = $adminRes.token }

Write-Host "`n=== 5. LOAD-BALANCED GET /properties (6 Calls) ==="
$firstId = $null
for ($i = 1; $i -le 6; $i++) {
    $r = Invoke-WebRequest -Uri "http://localhost:6001/properties" -Method GET -UseBasicParsing
    $arr = $r.Content | ConvertFrom-Json
    if (-not $firstId -and $arr.Count -gt 0) { $firstId = $arr[0].id }
    Write-Host "Call $i -> HTTP $($r.StatusCode) | Count: $($arr.Count) | X-Server-Port: $($r.Headers['X-Server-Port']) | JSON serverPort: $($arr[0].serverPort)"
}

Write-Host "`n=== 6. GET /properties/$firstId ==="
$single = Invoke-WebRequest -Uri "http://localhost:6001/properties/$firstId" -Method GET -UseBasicParsing
$singleObj = $single.Content | ConvertFrom-Json
Write-Host "GET /properties/$firstId -> HTTP $($single.StatusCode) | X-Server-Port: $($single.Headers['X-Server-Port']) | JSON serverPort: $($singleObj.serverPort)"

Write-Host "`n=== 7. POST / PUT / DELETE /properties (Load-Balanced) ==="
$createPayload = @{
    title = "LB Port Verification Villa"
    description = "Temporary verification listing"
    location = "Hyderabad, Telangana"
    price = 8500000.0
    propertyType = "VILLA"
    bedrooms = 3
    bathrooms = 3
    area = 2100.0
    status = "AVAILABLE"
} | ConvertTo-Json
$postResp = Invoke-WebRequest -Uri "http://localhost:6001/properties" -Method POST -Body $createPayload -ContentType "application/json" -Headers $headers -UseBasicParsing
$created = $postResp.Content | ConvertFrom-Json
Write-Host "POST /properties -> HTTP $($postResp.StatusCode) | ID: $($created.id) | X-Server-Port: $($postResp.Headers['X-Server-Port']) | JSON serverPort: $($created.serverPort)"

$updatePayload = @{
    title = "LB Port Verification Villa (Updated)"
    location = "Hyderabad, Telangana"
    price = 8600000.0
} | ConvertTo-Json
$putResp = Invoke-WebRequest -Uri "http://localhost:6001/properties/$($created.id)" -Method PUT -Body $updatePayload -ContentType "application/json" -Headers $headers -UseBasicParsing
$updated = $putResp.Content | ConvertFrom-Json
Write-Host "PUT /properties/$($created.id) -> HTTP $($putResp.StatusCode) | X-Server-Port: $($putResp.Headers['X-Server-Port']) | JSON serverPort: $($updated.serverPort)"

$delResp = Invoke-WebRequest -Uri "http://localhost:6001/properties/$($created.id)" -Method DELETE -Headers $headers -UseBasicParsing
$deleted = $delResp.Content | ConvertFrom-Json
Write-Host "DELETE /properties/$($created.id) -> HTTP $($delResp.StatusCode) | X-Server-Port: $($delResp.Headers['X-Server-Port']) | JSON serverPort: $($deleted.serverPort)"

Write-Host "`n=== 8. VISITS & INQUIRIES (Authenticated) ==="
$visitsResp = Invoke-WebRequest -Uri "http://localhost:6001/visits" -Method GET -Headers $headers -UseBasicParsing
Write-Host "GET /visits -> HTTP $($visitsResp.StatusCode) | Count: $(($visitsResp.Content | ConvertFrom-Json).Count)"
$inqResp = Invoke-WebRequest -Uri "http://localhost:6001/inquiries" -Method GET -Headers $headers -UseBasicParsing
Write-Host "GET /inquiries -> HTTP $($inqResp.StatusCode) | Count: $(($inqResp.Content | ConvertFrom-Json).Count)"

Write-Host "`n=== 9. FRONTEND & PROXY CHECK ==="
$fe = Invoke-WebRequest -Uri "http://localhost:5173/signin" -UseBasicParsing
Write-Host "GET http://localhost:5173/signin -> HTTP $($fe.StatusCode)"
$proxyProp = Invoke-WebRequest -Uri "http://localhost:5173/properties" -UseBasicParsing
Write-Host "Vite Proxy GET /properties -> HTTP $($proxyProp.StatusCode)"
