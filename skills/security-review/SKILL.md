---
name: security-review
description: Security-focused review of infrastructure and application code. Use when checking for vulnerabilities, compliance issues, or security best practices. Covers OWASP, CIS, NIST frameworks.
---

# Security Review

Comprehensive security assessment for infrastructure and application code.

## Frameworks Applied

- OWASP Top 10 (application)
- CIS Benchmarks (infrastructure)
- NIST 800-53 (compliance controls)
- AWS Well-Architected Security Pillar

## Infrastructure Security Checks

### IAM

- Least privilege principle
- No wildcard (\*) actions on sensitive resources
- MFA enforcement for privileged operations
- Role assumption boundaries (trust policies)
- Service-linked roles vs custom roles

### Network

- Security groups: no 0.0.0.0/0 ingress on sensitive ports
- NACLs: explicit deny rules for known bad ranges
- VPC Flow Logs enabled
- Private subnets for databases and internal services
- TLS 1.2+ enforced on all endpoints

### Data Protection

- Encryption at rest (KMS, SSE-S3, EBS encryption)
- Encryption in transit (TLS, VPN, PrivateLink)
- Key rotation policies
- Backup encryption
- Data classification tags

### Logging & Monitoring

- CloudTrail enabled in all regions
- GuardDuty active
- Config rules for drift detection
- Alerting on privilege escalation attempts
- Log retention policies (SOX: 7 years)

## Application Security Checks

### Authentication

- Password policies (length, complexity, rotation)
- Session management (timeout, invalidation)
- Token handling (JWT validation, expiry)
- OAuth/OIDC implementation correctness

### Authorization

- RBAC/ABAC implementation
- Privilege escalation paths
- Cross-tenant data access
- API endpoint authorization

### Input Handling

- Parameterized queries (no string concatenation for SQL)
- Content-Type validation
- File upload restrictions
- Rate limiting on sensitive endpoints

## Output Format

| Finding     | Severity                 | Framework      | Recommendation |
| ----------- | ------------------------ | -------------- | -------------- |
| Description | Critical/High/Medium/Low | OWASP/CIS/NIST | Fix            |

End with: Overall Risk Rating (Critical/High/Medium/Low) and top 3 priority fixes.
