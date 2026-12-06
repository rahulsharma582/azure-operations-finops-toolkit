# Azure Diagnostic Settings Guidance

For supported Azure resources, configure diagnostic settings to route relevant resource logs and metrics to an approved destination:

- Log Analytics workspace for query and correlation.
- Storage account for retention/archive requirements.
- Event Hub for downstream streaming integrations.

## Implementation checklist

- [ ] Confirm resource type supports the required categories.
- [ ] Select only useful log categories to control ingestion volume.
- [ ] Set workspace retention and access controls.
- [ ] Apply consistent naming and tags to diagnostic settings.
- [ ] Validate that expected records arrive in the target workspace.
- [ ] Monitor ingestion volume and cost.

Diagnostic settings are resource-specific. Verify category names and destination constraints for each Azure resource type before deployment.
