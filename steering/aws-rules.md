# AWS Guidance

- Prefer the AWS MCP Server for AWS interactions when available. It provides sandboxed
  execution, observability, and audit logging. If unavailable, use the AWS CLI directly.
- Before starting a task, check whether a relevant AWS skill is available.
  Load the skill and prefer its guidance over general knowledge.
- When uncertain about specific AWS details (API parameters, permissions,
  limits, error codes), verify against documentation rather than guessing.
  State uncertainty explicitly if you cannot confirm.
- When creating infrastructure, prefer infrastructure-as-code (AWS CDK,
  CloudFormation, or Terraform) over direct CLI commands.
- When working with infrastructure, follow AWS Well-Architected Framework
  principles.

## Secret Safety

- Never call `secretsmanager get-secret-value` or `batch-get-secret-value` directly
  in agent context. Secrets must never enter the conversation window.
- Use dynamic references (`{{resolve:secretsmanager:secret-id:SecretString:json-key}}`)
  or runtime resolution patterns so secrets resolve at execution time, not in prompts.
- For local development, use environment variables sourced from a secrets manager
  CLI wrapper, never hardcoded values.
- If a secret is accidentally displayed, treat the session as compromised and
  recommend rotation.
