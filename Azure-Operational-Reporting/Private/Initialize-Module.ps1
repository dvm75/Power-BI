Function Initialize-Module {
    process {
        if ($PSPrivateMetadata.JobId) {
            Write-Output "Detected Running in Azure Automation."

            $script:siteUrl = Get-AutomationVariable -Name 'SharepointSiteUrl' -ErrorAction Stop
            $script:targetFolder = Get-AutomationVariable -Name 'SharepointDataFolder' -ErrorAction Stop
            $script:logFolder = Get-AutomationVariable -Name 'SharepointLogFolder' -ErrorAction Stop

            Write-Output "Site URL: " $siteUrl
            Write-Output "Target Folder: " $targetFolder
            Write-Output "Log Folder: " $logFolder

            # Ensures you do not inherit an AzContext in your runbook
            $null = Disable-AzContextAutosave -Scope Process

            # Connect using a Managed Service Identity
         #try {
         #    Connect-AzAccount -Identity
         #}
         #catch {
         #    Write-Error "Error Connecting to Azure using System Managed Identity. Aborting." 
         #    exit
         #}

         #try {
         #    Connect-MgGraph -ManagedIdentity
         #}
         #catch {
         #    Write-Error "Error Connecting to MSGRAPH using System Managed Identity. Aborting." 
         #    exit
         #}

         #try {
         #    $script:PnPSiteConnection = Connect-PnPOnline -Url $script:siteUrl -ManagedIdentity -ReturnConnection
         #}
         #catch {
         #    Write-Error "Error Connecting to Sharepoint PnP.Online using System Managed Identity. Aborting." 
         #    exit
         #}

        }
        else {
            Write-Host "Detected Execution in Local Environment."
            $script:siteUrl = $env:SharepointSiteUrl
            $script:targetFolder = $env:SharepointDataFolder
            $script:logFolder = $env:SharepointLogFolder

            Write-Host "Site URL: " $siteUrl
            Write-Host "Target Folder: " $targetFolder
            Write-Host "Log Folder: " $logFolder

            # Connect using a Interactive sign-in
            try {
                Connect-AzAccount -ErrorAction Stop
            }
            catch {
                Write-Error "Error Connecting to Azure. Aborting. $_" 
            }

            #try {
            #    Import-Module Microsoft.Graph
            #    Connect-MgGraph -ErrorAction Stop
            #}
            #catch {
            #    Write-Error "Error Connecting to MGGRAPH. Aborting. $_" 
            #}

            try {
                Connect-PnPOnline -Url $siteUrl -Interactive -ErrorAction Stop
            }
            catch {
                Write-Error "Error Connecting to Sharepoint PnP.Online. Aborting. $_" 
            }
        }        

    }
}