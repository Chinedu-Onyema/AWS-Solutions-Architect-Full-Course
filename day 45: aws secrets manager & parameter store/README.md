# AWS Secrets Manager and AWS Systems Manager Parameter Store

## INTRODUCTION
AWS Secrets Manager protects sensitive credentials, such as database passwords, API keys, OAuth tokens, and SSH keys, with encryption, IAM access control, and built-in automatic rotation so secrets never end up in source code, GitHub repositories, or config files. AWS Systems Manager Parameter Store centralizes runtime configuration values (such as hostnames, ports, environment names, feature flags, and API endpoints) and can also store KMS-encrypted parameters.

## KEY TAKEWAYS AND COMPARISON POINTS COVERED IN THIS MODULE INCLUDE:

1) AWS Secrets Manager:

   Designed specifically for secrets and credentials required by EC2 instances, Lambda functions, and ECS/EKS containers

   Supports automatic rotation (e.g., rotating passwords on a recurring schedule) while IAM roles govern retrieval

2) AWS Systems Manager Parameter Store:

   Designed primarily for configuration parameters (e.g., /prod/db-host, /prod/db-port, /prod/app-version, /prod/api-url) with optional KMS encryption

   Lower cost model (standard parameters are free) and lacks built-in automatic password rotation


| DIMENSION | PARAMETER STORE | SECRETS MANAGER
| -------- | -------- | -------- |
| Primary Fit |	Configuration values (and optional encrypted values) | Passwords, API keys, tokens, SSH keys, DB credentials |
| Cost Profile | Lower cost (standard parameters are free) | Higher cost |
| Automatic Rotation | No built-in automatic password rotation	| Supports automatic secret rotation |
| Access Control | IAM policies (plus KMS for encrypted parameters)	| IAM policies + encryption |

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/APKnmpPuc-g
