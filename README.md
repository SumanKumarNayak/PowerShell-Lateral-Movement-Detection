# PowerShell Script to Detect Lateral Movement

## Project Description

This project implements a PowerShell script that analyzes Windows Security Event Logs to identify possible lateral movement activities. The script parses authentication events and extracts important details such as username, logon time, logon type, and target computer. Suspicious patterns like multiple logins from the same user across systems can be identified through the generated report.

## Technologies Used

* PowerShell 5.1
* Windows Security Event Logs
* Get-WinEvent

## Event IDs Monitored

* 4624 – Successful Logon
* 4625 – Failed Logon
* 4672 – Special privileges assigned to new logon

## Working

The script reads Security Event Logs using `Get-WinEvent`, extracts relevant logon information, and groups events by user accounts. The collected data is then exported into report files for analysis.

## How to Run

1. Open PowerShell as Administrator.
2. Navigate to the project folder.
3. Run the script:

```powershell
.\Detect-LateralMovement.ps1
```

## Output

The script generates:

* `LateralMovementReport.csv`
* `LateralMovementReport.html`

These reports contain extracted logon information for investigation and analysis.

## Project Files

```
Detect-LateralMovement.ps1
LateralMovementReport.csv
LateralMovementReport.html
README.md
```
