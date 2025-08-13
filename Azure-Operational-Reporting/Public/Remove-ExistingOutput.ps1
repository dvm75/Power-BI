Function Remove-ExistingOutput {
    [CmdletBinding()]
    param (
        # Parameter help description
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$taskName,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [PnP.PowerShell.Commands.Base.PnPConnection]$pnpConnection
    )
    process {
        try {
            $file = [String]::Format("{0}{1}.csv", $targetFolder, $taskName)
            $existanceCheck = Get-PnPFile -Url ($file) -Connection $pnpConnection -ErrorAction Continue
            
            if($existanceCheck){
                    Write-Output "Removing existing output file: $($file)"
                    Remove-PnPFile -SiteRelativeUrl ($file) -Connection $pnpConnection -Force -ErrorAction Continue
            }
            
        }
        catch {
            if ($PSItem.Exception.Message){
                Write-Error -Message "$($PSItem.Exception.Message)" -ErrorAction Continue
                throw "$($PSItem.Exception.Message)"
            }
            Write-Error -Message "Failed to remove existing output file $($file): $_" -ErrorAction Continue
        }
    }
}