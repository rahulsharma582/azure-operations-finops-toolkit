[CmdletBinding()]
param(
    [string[]]$RequiredTags = @("owner", "environment", "project", "costCenter"),
    [ValidateRange(1, 1000)]
    [int]$PageSize = 1000,
    [string]$OutputPath
)

$ErrorActionPreference = "Stop"

if (-not (Get-Module -ListAvailable -Name Az.ResourceGraph)) {
    throw "Az.ResourceGraph is required. Install with: Install-Module Az.ResourceGraph -Scope CurrentUser"
}
if (-not (Get-AzContext)) {
    throw "No Azure context found. Run Connect-AzAccount and select the intended subscription first."
}

$query = "Resources | project id, name, type, resourceGroup, subscriptionId, tags"
$resources = @(Search-AzGraph -Query $query -First $PageSize)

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
    $findings = @($findings | Sort-Object ResourceGroup, Name)
    $findings | Format-Table -AutoSize
    if ($OutputPath) {
        $findings | Export-Csv -Path $OutputPath -NoTypeInformation -Encoding utf8
        Write-Output "Report saved to $OutputPath"
    }
} else {
    Write-Output "No missing required tags found in the queried result set."
}

if ($resources.Count -eq $PageSize) {
    Write-Warning "The result limit was reached. Re-run with a narrower scope or implement ARG pagination for a complete estate-wide audit."
}

# Read-only report: this script intentionally makes no resource changes.
