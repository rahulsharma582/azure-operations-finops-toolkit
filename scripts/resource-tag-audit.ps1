[CmdletBinding()]
param(
    [string[]]$RequiredTags = @("owner", "environment", "project", "costCenter"),
    [ValidateRange(1, 1000)]
    [int]$PageSize = 1000
)

$ErrorActionPreference = "Stop"

if (-not (Get-Module -ListAvailable -Name Az.ResourceGraph)) {
    throw "Az.ResourceGraph is required. Install with: Install-Module Az.ResourceGraph -Scope CurrentUser"
}
if (-not (Get-AzContext)) {
    throw "No Azure context found. Run Connect-AzAccount and select the intended subscription first."
}

$query = "Resources | project id, name, type, resourceGroup, subscriptionId, tags"
$resources = Search-AzGraph -Query $query -First $PageSize

$findings = foreach ($resource in $resources) {
    $tagMap = @{}
    if ($null -ne $resource.tags) {
        foreach ($key in $resource.tags.Keys) {
            $tagMap[[string]$key] = [string]$resource.tags[$key]
        }
    }

    $missing = foreach ($required in $RequiredTags) {
        if (-not $tagMap.ContainsKey($required) -or [string]::IsNullOrWhiteSpace($tagMap[$required])) {
            $required
        }
    }

    if ($missing) {
        [pscustomobject]@{
            ResourceGroup = $resource.resourceGroup
            Name          = $resource.name
            Type          = $resource.type
            MissingTags   = ($missing -join ",")
            ResourceId    = $resource.id
        }
    }
}

if ($findings) {
    $findings | Sort-Object ResourceGroup, Name | Format-Table -AutoSize
} else {
    Write-Output "No missing required tags found in the returned resource set."
}

# Read-only report: this script intentionally makes no resource changes.
