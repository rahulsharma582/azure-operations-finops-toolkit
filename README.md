# Azure Operations, FinOps & Observability Toolkit

![Azure Monitor](https://img.shields.io/badge/Azure_Monitor-observability-0078D4?logo=microsoftazure) ![PowerShell](https://img.shields.io/badge/PowerShell-automation-5391FE?logo=powershell) ![Python](https://img.shields.io/badge/Python-ready-3776AB)

Operational patterns for Azure Monitor, Log Analytics, Application Insights, diagnostic settings, tagging governance and cost-review workflows.

## Operations architecture

```mermaid
flowchart LR
  RES[Azure resources] --> DIAG[Diagnostic settings]
  DIAG --> LAW[Log Analytics]
  APP[Application Insights] --> DASH[Operational dashboards]
  LAW --> ALERT[Azure Monitor alerts]
  ALERT --> RESP[Incident response]
  TAG[Resource tags] --> COST[Cost review and allocation]
  COST --> OPT[Rightsizing and cleanup review]
```

## Suggested structure

```text
.
├── scripts/
│   └── resource-tag-audit.ps1
├── policies/
│   └── tagging-standard.md
├── runbooks/
│   └── cost-review-checklist.md
└── README.md
```

## Prerequisites

Azure CLI authenticated to the intended tenant/subscription. The tag-audit script uses Azure Resource Graph and is read-only: it reports findings and does not modify or delete resources.

## Example

```powershell
Connect-AzAccount
Set-AzContext -SubscriptionId "<SUBSCRIPTION_ID>"
./scripts/resource-tag-audit.ps1 -RequiredTags owner,environment,project,costCenter
```

No cost-savings figure or production SLA is claimed. Establish baselines from Azure Cost Management exports and actual service telemetry before publishing measured outcomes.
