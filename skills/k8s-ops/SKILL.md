---
name: k8s-ops
description: Kubernetes operations and troubleshooting. Use when working with EKS clusters, debugging pod issues, managing deployments, or writing K8s manifests.
---

# Kubernetes Operations

Kubernetes troubleshooting, operations, and manifest creation.

## Troubleshooting Pods

### Pod Not Starting

```bash
kubectl describe pod <name> -n <ns>     # Check Events section
kubectl logs <pod> -n <ns> --previous   # Previous container logs
kubectl get events -n <ns> --sort-by='.lastTimestamp'
```

Common causes:

- **ImagePullBackOff**: Wrong image name, missing ECR permissions, or registry auth
- **CrashLoopBackOff**: Application crash — check logs
- **Pending**: Insufficient resources, node affinity mismatch, PVC not bound
- **Init:Error**: Init container failing

### Pod Running But Unhealthy

```bash
kubectl exec -it <pod> -n <ns> -- /bin/sh   # Shell into pod
kubectl top pod <pod> -n <ns>                # Resource usage
kubectl port-forward <pod> 8080:8080 -n <ns> # Test locally
```

### Network Issues

```bash
kubectl get svc -n <ns>                      # Service endpoints
kubectl get endpoints <svc> -n <ns>          # Backend pods
kubectl get networkpolicy -n <ns>            # Network policies
kubectl run debug --image=busybox -it --rm -- wget -qO- <svc>.<ns>.svc.cluster.local
```

## Manifest Best Practices

### Deployments

- Always set resource requests AND limits
- Use `podDisruptionBudget` for HA
- Set `terminationGracePeriodSeconds` appropriately
- Use `topologySpreadConstraints` for zone distribution
- Set `securityContext` (non-root, read-only filesystem)

### Security

- No `privileged: true`
- No `hostNetwork: true` unless absolutely required
- Use `serviceAccountName` with IRSA for AWS access
- Set `automountServiceAccountToken: false` when not needed
- Use NetworkPolicies to restrict pod-to-pod traffic

### Observability

- Liveness probe: "is the process alive?" (restart if fails)
- Readiness probe: "can it serve traffic?" (remove from LB if fails)
- Startup probe: for slow-starting apps (prevents premature kills)

## EKS-Specific

- Use IRSA (IAM Roles for Service Accounts) not node roles
- Use Karpenter or Cluster Autoscaler for scaling
- Use AWS Load Balancer Controller for ingress
- Use EBS CSI driver for persistent volumes
- Use ExternalDNS for Route53 integration
