Import-Module Az
Import-Module Microsoft.Graph


Connect-AzAccount
Connect-MgGraph -Scopes "AppRoleAssignment.ReadWrite.All", "Application.Read.All"

$managedIdentity = Get-AzADServicePrincipal -DisplayName "AA-BJSS-Ops-Dashboard"

$graphSPN = Get-MgServicePrincipal -Filter "AppId eq '00000003-0000-0000-c000-000000000000'"

$permissions = @()
# Set permission scope
$permissions = @(
    "Directory.Read.All",
    "LicenseAssignment.ReadWrite.All"
    )

foreach ($permission in $permissions) {

    # Find app role with those permissions
    $appRole = $graphSPN.AppRoles |
    Where-Object Value -eq $permission |
    Where-Object AllowedMemberTypes -contains "Application"

    $bodyParam = @{
        PrincipalId = $managedIdentity.Id
        ResourceId  = $graphSPN.Id
        AppRoleId   = $appRole.Id
    }
    New-MgServicePrincipalAppRoleAssignment -ServicePrincipalId $managedIdentity.Id -BodyParameter $bodyParam
}
