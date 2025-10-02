# Orion PS Monitor - App Readiness Running?
# Returns: "statistic: 1" if Running, else "statistic: 0"

$svcName = 'AppReadiness'   # Service name for "App Readiness"

try {
    # Try by service name first
    $svc = Get-Service -Name $svcName -ErrorAction SilentlyContinue

    # Fallback by display name in case the service name is customized
    if (-not $svc) {
        $svc = Get-Service -ErrorAction SilentlyContinue |
               Where-Object { $_.DisplayName -eq 'App Readiness' } |
               Select-Object -First 1
    }

    if (-not $svc) {
        Write-Output "message: Service 'App Readiness' not found."
        Write-Output "statistic: 0"
        return
    }

    $isRunning = [int]($svc.Status -eq 'Running')
    Write-Output ("message: App Readiness status = {0}" -f $svc.Status)
    Write-Output ("statistic: {0}" -f $isRunning)
}
catch {
    Write-Output ("message: Error checking App Readiness: {0}" -f $_.Exception.Message)
    Write-Output "statistic: 0"
}
