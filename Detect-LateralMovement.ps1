Write-Host "Reading Security Logs..."

$events = Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4624
} -MaxEvents 500

$data = foreach ($event in $events) {
    [PSCustomObject]@{
        TimeCreated = $event.TimeCreated
        User        = $event.Properties[5].Value
        LogonType   = $event.Properties[8].Value
        Computer    = $event.MachineName
    }
}

Write-Host "Total extracted records:" $data.Count

# ---- Lateral Movement Detection Logic ----
$suspicious = $data |
    Where-Object { $_.User -ne "SYSTEM" } |
    Group-Object User |
    Where-Object { ($_.Group.Computer | Select-Object -Unique).Count -gt 1 }

Write-Host "`nPossible lateral movement detected:`n"

$suspicious | ForEach-Object {
    $_.Group
}

# Export report
$reportPath = "C:\Users\HP\LateralMovementReport.csv"

$data | Export-Csv -Path $reportPath -NoTypeInformation

Write-Host "`nReport generated at:" $reportPath

# Export HTML report
$htmlPath = "C:\Users\HP\LateralMovementReport.html"

$data | ConvertTo-Html -Title "Lateral Movement Detection Report" |
Out-File $htmlPath

Write-Host "HTML report generated at:" $htmlPath