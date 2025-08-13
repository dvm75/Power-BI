Function Write-TaskData {
    [CmdletBinding()]
    param (
        # Parameter help description
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$taskName,
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [int]$rowCount,        
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [PSCustomObject]$data,
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [PnP.PowerShell.Commands.Base.PnPConnection]$pnpConnection
    )
    process {
        Write-Output "Write Task Data for task: $($taskName)"
        $file = [String]::Format("{0}{1}.csv", $targetFolder, $taskName)

        $csvData = $data | ConvertTo-Csv -NoTypeInformation | Out-String
    
        try{
            Write-Output "Updating $file"
            #Add-PnPFile -Folder $targetFolder -FileName "$($taskName).csv" -Content $csvData
            Add-PnPFile -Folder $targetFolder -FileName "$($taskName).csv" -Content $csvData -Values @{"RowCount" = $rowCount} -Connection $pnpConnection 
            
        }
        catch{
            Write-Error -Message "Failed to update $($file): $_" -ErrorAction Continue
        }

    }
}