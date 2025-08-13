Function Update-EventLog {
    [CmdletBinding()]
    param (
        # Parameter help description

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$taskName,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [datetime]$startTime,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$count,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [PnP.PowerShell.Commands.Base.PnPConnection]$pnpConnection

    )
    process {
        Write-Output "Updating event-log for task: $($taskName)"
        $eventLogData = Get-PnPFile -Url ($logFolder + "event-log.csv") -AsString -Connection $pnpConnection | ConvertFrom-Csv
        
        if($eventLogData){
            $logData = @(
                [pscustomobject]@{
                    StartTime = $startTime.ToString("dd/MM/yyyy HH:mm")
                    EndTime   = Get-Date -f 'dd/MM/yyyy HH:mm'
                    TaskName  = $taskName            
                    Count     = $count
                }
            )
            $eventLogData += $logData
        }else{
            $eventLogData = @(
                [pscustomobject]@{
                    StartTime = $startTime.ToString("dd/MM/yyyy HH:mm")
                    EndTime   = Get-Date -f 'dd/MM/yyyy HH:mm'
                    TaskName  = $taskName            
                    Count     = $count
                }
            )
        }
        $csvData = $eventLogData | ConvertTo-Csv -NoTypeInformation | Out-String
        try{
            Write-Output "Updating event-log file"
            Add-PnPFile -Folder $logFolder -FileName "event-log.csv" -Content $csvData -Connection $pnpConnection
        }
        catch{
            Write-Error -Message "Failed to update event-log file: $_" -ErrorAction Continue
        }

    }
}