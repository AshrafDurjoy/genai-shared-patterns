---
name: aws-troubleshoot
description: AWS service troubleshooting and diagnostics. Use when debugging AWS resource issues, connectivity problems, permission errors, or service failures.
---

# AWS Troubleshooting

Systematic approach to diagnosing AWS service issues.

## Common Patterns

### Permission Denied / Access Denied

1. Check IAM policy (identity-based + resource-based)
2. Check SCP (Service Control Policies) at org level
3. Check permission boundaries
4. Check VPC endpoint policies
5. Check KMS key policies for encrypted resources
6. Use `aws iam simulate-principal-policy` to test

### Connectivity Issues

1. Security Groups (stateful - check inbound rules)
2. NACLs (stateless - check both inbound AND outbound)
3. Route tables (is there a route to the destination?)
4. VPC peering / TGW routes (cross-VPC)
5. DNS resolution (VPC DNS settings, Route53 resolver rules)
6. NAT Gateway / Internet Gateway for outbound
7. VPC Endpoints for AWS service access

### ECS/EKS Task Failures

1. Check task stopped reason: `aws ecs describe-tasks`
2. Check CloudWatch logs for container output
3. Check task role permissions
4. Check image pull (ECR permissions, image exists)
5. Check resource limits (CPU/memory)
6. Check health check configuration

### Terraform State Issues

1. `terraform state list` - verify resource exists in state
2. `terraform state show <resource>` - check current state
3. `terraform import` - for resources created outside TF
4. `terraform state rm` - for resources to be unmanaged
5. Check DynamoDB lock table for stuck locks

### Lambda Failures

1. Check CloudWatch Logs for error output
2. Check timeout vs execution duration
3. Check memory allocation vs usage
4. Check VPC configuration (if in VPC, needs NAT for internet)
5. Check environment variables and secrets
6. Check layer compatibility

## Diagnostic Commands

```bash
# Who am I?
aws sts get-caller-identity

# What can I do?
aws iam simulate-principal-policy --policy-source-arn <role-arn> --action-names <action>

# VPC connectivity
aws ec2 describe-security-groups --group-ids <sg-id>
aws ec2 describe-network-acls --filters "Name=association.subnet-id,Values=<subnet-id>"
aws ec2 describe-route-tables --filters "Name=association.subnet-id,Values=<subnet-id>"

# Recent events
aws cloudtrail lookup-events --lookup-attributes AttributeKey=ResourceName,AttributeValue=<resource>
```
