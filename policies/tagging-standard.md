# Azure Resource Tagging Standard

Define and enforce a consistent tag contract for allocation, ownership and lifecycle governance.

| Tag | Purpose | Example |
|---|---|---|
| owner | Accountable team or contact | platform-team |
| environment | Workload stage | dev / uat / prod |
| project | Application or initiative | axion |
| costCenter | Finance allocation identifier | CC-0001 |
| managed_by | Provisioning mechanism | terraform |

Use lowercase keys consistently. Do not put personal data, credentials or confidential business values in tags. Validate mandatory tags through Azure Policy and review exemptions periodically.
