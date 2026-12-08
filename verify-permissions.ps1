
# Vault ACL Permission Verification
# Run this script using the restricted deployment-job token.

$ErrorActionPreference = "Continue"

Write-Host "`n=== Vault ACL Permission Checks ===" -ForegroundColor Cyan

# 1. Allowed: Read demo-a
Write-Host "`n[TEST 1] Read secret/demo-a (Expected: ALLOWED)"
vault kv get secret/demo-a
$readA = $LASTEXITCODE
Write-Host "Exit code: $readA"

# 2. Denied: Read demo-b
Write-Host "`n[TEST 2] Read secret/demo-b (Expected: DENIED)"
vault kv get secret/demo-b
$readB = $LASTEXITCODE
Write-Host "Exit code: $readB"

# 3. Denied: Write demo-a
Write-Host "`n[TEST 3] Write secret/demo-a (Expected: DENIED)"
vault kv put secret/demo-a name="Blocked"
$writeA = $LASTEXITCODE
Write-Host "Exit code: $writeA"

# 4. Denied: Create or modify an ACL policy
Write-Host "`n[TEST 4] Write ACL policy (Expected: DENIED)"
vault policy write demo-a-reader .\demo-a-reader.hcl
$policyWrite = $LASTEXITCODE
Write-Host "Exit code: $policyWrite"

Write-Host "`n=== Verification Summary ==="
Write-Host "Read demo-a: $readA (expected 0)"
Write-Host "Read demo-b: $readB (expected non-zero)"
Write-Host "Write demo-a: $writeA (expected non-zero)"
Write-Host "Write policy: $policyWrite (expected non-zero)"

# 5. Denied: Create demo-b
Write-Host "`n[TEST 5] Create secret/demo-b (Expected: DENIED)"
vault kv put secret/demo-b name="Blocked"
$createB = $LASTEXITCODE
Write-Host "Exit code: $createB"

# 6. Denied: List ACL policies
Write-Host "`n[TEST 6] List ACL policies (Expected: DENIED)"
vault policy list
$policyList = $LASTEXITCODE
Write-Host "Exit code: $policyList"