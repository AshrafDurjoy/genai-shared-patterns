---
name: incident-response
description: Incident response and troubleshooting workflow. Use when debugging production issues, outages, or performance degradation. Provides structured triage and resolution steps.
---

# Incident Response

Structured approach to production incident triage and resolution.

## Triage (First 5 minutes)

1. **Scope**: What's affected? (service, region, users, data)
2. **Impact**: Customer-facing? Revenue impact? Data loss risk?
3. **Timeline**: When did it start? What changed recently?
4. **Severity**: P1 (full outage) / P2 (degraded) / P3 (minor) / P4 (cosmetic)

## Diagnosis

### AWS-Specific Checks

```
# Recent deployments
aws cloudtrail lookup-events --lookup-attributes AttributeKey=EventName,AttributeValue=UpdateService --max-items 10

# Service health
aws health describe-events --filter "eventTypeCategories=issue"

# Resource metrics
aws cloudwatch get-metric-statistics --namespace AWS/ECS --metric-name CPUUtilization --period 300 --statistics Average --start-time <time> --end-time <time>
```

### Kubernetes Checks

```
kubectl get events --sort-by='.lastTimestamp' -A | tail -20
kubectl top pods -A --sort-by=memory
kubectl get pods -A | grep -v Running
```

### Common Root Causes

- **Deployment**: Recent code/config change → rollback
- **Capacity**: Resource exhaustion (CPU, memory, connections, IOPS)
- **Dependency**: Upstream service failure or timeout
- **Network**: Security group change, route table, DNS
- **Data**: Schema migration, data corruption, full disk
- **Certificate**: Expired TLS cert, rotated secret

## Resolution Steps

1. **Mitigate** first (rollback, scale up, failover)
2. **Communicate** (status page, stakeholders, Slack)
3. **Fix** root cause
4. **Verify** fix in production
5. **Document** in postmortem

## Postmortem Template

- **Incident**: Title and date
- **Duration**: Start → Detection → Mitigation → Resolution
- **Impact**: Users affected, revenue impact, SLA breach
- **Root Cause**: What actually broke
- **Timeline**: Minute-by-minute actions
- **Action Items**: Preventive measures with owners and deadlines
- **Lessons Learned**: What went well, what didn't
