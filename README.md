<div align="center">

<img src="https://capsule-render.vercel.app/api?type=rounded&height=150&color=0:431407,50:EA580C,100:FACC15&text=AZURE%20OPERATIONS%20%26%20FINOPS&fontColor=FFFFFF&fontSize=31&animation=twinkling" width="100%" alt="Azure Operations FinOps Toolkit"/>

![Azure Monitor](https://img.shields.io/badge/Azure_Monitor-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=for-the-badge&logo=powershell&logoColor=white)
![FinOps](https://img.shields.io/badge/FinOps-EA580C?style=for-the-badge)
![Observability](https://img.shields.io/badge/Observability-0F766E?style=for-the-badge)

**Operational visibility, resource governance and repeatable cost reviews.**

</div>

## 🎯 Project Overview

A practical toolkit for Azure resource tagging, cost review and observability workflows using Azure Monitor, Log Analytics and Application Insights.

The included PowerShell tag audit is read-only: it reports missing required tags and does not modify or delete Azure resources.

## 📡 Observability & Governance Flow

```mermaid
flowchart TD
  RES[Azure Resources] --> TAG[Tag Governance]
  RES --> DIAG[Diagnostic Settings]
  DIAG --> LAW[Log Analytics Workspace]
  APP[Application Insights] --> MON[Azure Monitor]
  LAW --> MON
  MON --> ALERT[Alerts and Dashboards]
  ALERT --> OPS[Operations Response]
  TAG --> COST[Cost Allocation Review]
  COST --> OPT[Rightsizing Recommendations]
```

## 📁 Repository Structure

```text
.
├── policies/
│   ├── tagging-standard.md
│   └── diagnostic-settings-guidance.md
├── queries/
│   ├── availability-and-errors.kql
│   └── resource-heartbeat.kql
├── runbooks/
│   └── cost-review-checklist.md
├── scripts/
│   └── resource-tag-audit.ps1
├── .gitignore
├── LICENSE
└── README.md
```

## ⚡ Quick Start

Prerequisites: Azure PowerShell context and the Az.ResourceGraph module.

```powershell
Install-Module Az.ResourceGraph -Scope CurrentUser
Connect-AzAccount
Get-AzContext
./scripts/resource-tag-audit.ps1 -RequiredTags owner,environment,project,costCenter
```

## 📊 Operations Checklist

- [ ] Confirm subscription and billing scope before review
- [ ] Check resource ownership and mandatory tags
- [ ] Review diagnostic settings and Log Analytics ingestion
- [ ] Confirm Application Insights availability for application telemetry
- [ ] Review alert action groups and incident ownership
- [ ] Identify idle or underutilized resources for owner review
- [ ] Record cost recommendations with evidence and approval

## 🔐 Safe Automation Principles

- Start with read-only inventory and reporting.
- Require owner approval before resizing or deleting resources.
- Do not put credentials or personal data in tags.
- Validate cost recommendations against workload requirements and availability.
- Use actual Azure Cost Management exports for measured savings; this repository does not claim a savings percentage or production SLA.

## 📌 Maintainer

[rahulsharma582](https://github.com/rahulsharma582) · Azure Monitor · Log Analytics · PowerShell · FinOps
