$ErrorActionPreference = "Continue"

Write-Host "--- 1. Testing Preflight OPTIONS on Gateway /user/signin ---"
$preflight = Invoke-WebRequest -Uri 'http://localhost:6001/user/signin' -Method Options -Headers @{
    'Origin' = 'http://localhost:5173'
    'Access-Control-Request-Method' = 'POST'
    'Access-Control-Request-Headers' = 'Content-Type'
} -UseBasicParsing

Write-Host "Preflight Status: $($preflight.StatusCode)"
Write-Host "Allow-Origin: $($preflight.Headers['Access-Control-Allow-Origin'])"
Write-Host "Allow-Methods: $($preflight.Headers['Access-Control-Allow-Methods'])"

Write-Host "`n--- 2. Testing Direct POST /user/signin (Client) ---"
$loginBody = @{
    username = 'client'
    password = 'client123'
} | ConvertTo-Json

$loginResp = Invoke-WebRequest -Uri 'http://localhost:6001/user/signin' -Method Post -Body $loginBody -ContentType 'application/json' -Headers @{
    'Origin' = 'http://localhost:5173'
} -UseBasicParsing

Write-Host "Login Status: $($loginResp.StatusCode)"
Write-Host "Allow-Origin: $($loginResp.Headers['Access-Control-Allow-Origin'])"
Write-Host "Body: $($loginResp.Content)"

Write-Host "`n--- 3. Testing POST /user/signup (Registration) ---"
$rand = Get-Random -Minimum 1000 -Maximum 9999
$signupBody = @{
    username = "testclient$rand"
    password = "TestPassword123!"
    email = "testclient$rand@primehaven.com"
    fullName = "Test Client $rand"
    phone = "555019$rand"
    role = 1
} | ConvertTo-Json

$signupResp = Invoke-WebRequest -Uri 'http://localhost:6001/user/signup' -Method Post -Body $signupBody -ContentType 'application/json' -Headers @{
    'Origin' = 'http://localhost:5173'
} -UseBasicParsing

Write-Host "Signup Status: $($signupResp.StatusCode)"
Write-Host "Signup Body: $($signupResp.Content)"

Write-Host "`n--- 4. Testing POST /user/signin with Newly Registered User ---"
$newLoginBody = @{
    username = "testclient$rand"
    password = "TestPassword123!"
} | ConvertTo-Json

$newLoginResp = Invoke-WebRequest -Uri 'http://localhost:6001/user/signin' -Method Post -Body $newLoginBody -ContentType 'application/json' -Headers @{
    'Origin' = 'http://localhost:5173'
} -UseBasicParsing

Write-Host "New User Login Status: $($newLoginResp.StatusCode)"
Write-Host "New User Login Body: $($newLoginResp.Content)"

Write-Host "`n--- 5. Testing Vite Proxy directly on Port 5173 (/user/signin) ---"
$proxyLoginBody = @{
    username = 'admin'
    password = 'admin123'
} | ConvertTo-Json

try {
    $proxyResp = Invoke-RestMethod -Uri 'http://localhost:5173/user/signin' -Method Post -Body $proxyLoginBody -ContentType 'application/json'
    Write-Host "Vite Proxy Login: Success! Admin Token Received = $( $null -ne $proxyResp.token ), Role = $( $proxyResp.role )"
} catch {
    Write-Host "Vite Proxy Login Failed: $_"
}
