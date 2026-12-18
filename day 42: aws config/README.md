# AWS Config

## INTRODUCTION
AWS Config records resource configurations, tracks configuration drift and change history over time, and evaluates resources against compliance rules across services such as EC2, S3, IAM, and security groups. Billing is usage-driven per AWS Region and account, primarily around recorded configuration items (e.g., ~$0.003 per continuous CI in us-east-1) and rule evaluations, so scoping recording carefully prevents unexpected costs.

## KEY CONCEPTS AND CAPABILITIES COVERED IN THIS MODULE INCLUDE:

1) Configuration Management Pillars:

   Recording Configurations: Captures point-in-time state snapshots of tracked AWS resources

   Tracking Changes: Maintains a timeline of configuration diffs for audits and incident troubleshooting

   Compliance Checking: Evaluates resources as compliant or non-compliant against defined guardrails

2) AWS Config Rules:

   AWS Managed Rules: Pre-built checks such as s3-bucket-server-side-encryption-enabled and ec2-instance-no-public-ip

   Custom Rules: Lambda-backed checks for organization-specific standards (such as instance sizing or IAM permission boundaries)

## AWS CONFIG vs. CLOUDTRAIL vs. CLOUDWATCH

| SERVICE | PRIMARY FOCUS | TYPICAL EXAMPLE
| -------- | -------- | -------- |
| AWS Config | Resource configuration state, change history, and rule compliance | Detecting an S3 bucket changing from private to public or violating encryption rules |
| AWS CloudTrail | Account API call history (who made what request, from where, and when) | Identifying which IAM user or CLI session deleted an EC2 instance |
| AWS CloudWatch | Operational metrics, logs, dashboards, and threshold alarms | Alerting via SNS or scaling out when EC2 CPU utilization exceeds 80% |

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/w3Kb76XWzpU
