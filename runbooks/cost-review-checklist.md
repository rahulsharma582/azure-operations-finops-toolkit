# Azure Cost Review Checklist

## Before review
- [ ] Select the correct billing scope, subscription and reporting period.
- [ ] Export cost data from Azure Cost Management.
- [ ] Confirm resource ownership and required tags.
- [ ] Compare spend against an approved budget and prior period.

## Review
- [ ] Identify unused or underutilized compute.
- [ ] Review managed disk and snapshot lifecycle.
- [ ] Check storage tiers, redundancy and transaction patterns.
- [ ] Review public IPs, NAT, load balancers and network egress.
- [ ] Review AKS node pools, requests/limits and autoscaling.
- [ ] Check database tier, storage and backup retention.
- [ ] Validate reservations or savings plans against stable usage.

## Actions
Record recommendation, owner, estimated monthly impact, risk, validation method and approval. Do not delete or resize production resources based solely on a report; obtain owner approval and schedule a change.
