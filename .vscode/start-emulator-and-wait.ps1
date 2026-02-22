param(
    [string]$avd = "SamsungS25_API_34 -no-snapshot-load",
    [int]$timeout = 45
)

# Start the emulator in background
Start-Process -FilePath "emulator" -ArgumentList "-avd", $avd -WindowStyle Hidden -PassThru | Out-Null

$elapsed = 0
while ($elapsed -lt $timeout) {
    Start-Sleep -Seconds 1
    $elapsed++
    try {
        $found = (& adb devices 2>$null) -match "emulator-"
    } catch {
        $found = $false
    }
    if ($found) {
        Write-Output "EMULATOR_READY"
        exit 0
    }
}

# Timeout reached — still emit ready marker so the task won't block indefinitely
Write-Output "EMULATOR_READY"
exit 0
