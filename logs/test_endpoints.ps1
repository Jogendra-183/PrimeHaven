$ErrorActionPreference = "Continue"

Write-Host "=== 1. TESTING AUTH SIGNIN (Admin) via Gateway ==="
$adminBody = @{ username = 'admin'; password = 'admin123' } | ConvertTo-Json
$adminRes = Invoke-RestMethod -Uri 'http://localhost:6001/user/signin' -Method POST -Body $adminBody -ContentType 'application/json'
Write-Host "Admin Token Received: $( $null -ne $adminRes.token )"
Write-Host "Admin Role: $( $adminRes.role )"
Write-Host "Admin Username: $( $adminRes.username )"

Write-Host "`n=== 2. TESTING AUTH SIGNIN (Agent) via Gateway ==="
$agentBody = @{ username = 'agent'; password = 'agent123' } | ConvertTo-Json
$agentRes = Invoke-RestMethod -Uri 'http://localhost:6001/user/signin' -Method POST -Body $agentBody -ContentType 'application/json'
Write-Host "Agent Token Received: $( $null -ne $agentRes.token )"
Write-Host "Agent Role: $( $agentRes.role )"

Write-Host "`n=== 3. TESTING AUTH SIGNIN (Client) via Gateway ==="
$clientBody = @{ username = 'client'; password = 'client123' } | ConvertTo-Json
$clientRes = Invoke-RestMethod -Uri 'http://localhost:6001/user/signin' -Method POST -Body $clientBody -ContentType 'application/json'
Write-Host "Client Token Received: $( $null -ne $clientRes.token )"
Write-Host "Client Role: $( $clientRes.role )"

Write-Host "`n=== 4. TESTING SIGNUP (New User) via Gateway ==="
$rand = Get-Random -Minimum 1000 -Maximum 9999
$newUser = @{
    username = "newuser$rand"
    email = "newuser$rand@example.com"
    password = "Password123!"
    role = 1
} | ConvertTo-Json
$signupRes = Invoke-RestMethod -Uri 'http://localhost:6001/user/signup' -Method POST -Body $newUser -ContentType 'application/json'
Write-Host "Signup Response: $($signupRes | ConvertTo-Json -Compress)"

Write-Host "`n=== 5. TESTING SIGNIN with Newly Registered User ==="
$newSigninBody = @{ username = "newuser$rand"; password = "Password123!" } | ConvertTo-Json
$newSigninRes = Invoke-RestMethod -Uri 'http://localhost:6001/user/signin' -Method POST -Body $newSigninBody -ContentType 'application/json'
Write-Host "New User Token Received: $( $null -ne $newSigninRes.token )"
Write-Host "New User Role: $( $newSigninRes.role )"

Write-Host "`n=== 6. TESTING PROPERTY CATALOG via Gateway ==="
$props = Invoke-RestMethod -Uri 'http://localhost:6001/properties' -Method GET
Write-Host "Total Properties in Catalog: $( $props.Count )"
if ($props.Count -gt 0) {
    Write-Host "Sample Property: $( $props[0].title ) - $$( $props[0].price ) in $( $props[0].city )"
}

Write-Host "`n=== 7. TESTING FRONTEND PAGES (HTTP Status) ==="
$urls = @(
    'http://localhost:5173/',
    'http://localhost:5173/signin',
    'http://localhost:5173/signup',
    'http://localhost:5173/properties',
    'http://localhost:5173/admin/dashboard',
    'http://localhost:5173/agent/dashboard',
    'http://localhost:5173/client/dashboard'
)
foreach ($u in $urls) {
    try {
        $resp = Invoke-WebRequest -Uri $u -UseBasicParsing -TimeoutSec 5
        Write-Host "$u -> HTTP $( $resp.StatusCode ) OK"
    } catch {
        Write-Host "$u -> FAILED: $_"
    }
}

Write-Host "`n=== 8. TESTING AUTHENTICATED VISITS & INQUIRIES via Gateway ==="
$token = $adminRes.token
$headers = @{ Authorization = "Bearer $token" }

try {
    $visits = Invoke-RestMethod -Uri 'http://localhost:6001/visits' -Method GET -Headers $headers
    Write-Host "Visits API HTTP 200 OK - Records: $( $visits.Count )"
} catch {
    Write-Host "Visits API Failed: $_"
}

try {
    $inquiries = Invoke-RestMethod -Uri 'http://localhost:6001/inquiries' -Method GET -Headers $headers
    Write-Host "Inquiries API HTTP 200 OK - Records: $( $inquiries.Count )"
} catch {
    Write-Host "Inquiries API Failed: $_"
}
