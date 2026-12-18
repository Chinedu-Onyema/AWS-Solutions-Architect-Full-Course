# AWS Systems Manager (SSM) and AWS Session Manager

## INTRODUCTION

AWS Systems Manager (SSM) provides a centralized operations hub for viewing, controlling, and automating Amazon EC2 instances, on-premises servers, and hybrid/multicloud environments. AWS Session Manager is an SSM capability that delivers auditable, IAM-governed remote shell access, plus port forwarding, without SSH keys, RDP credentials, bastion hosts, or inbound firewall ports.

## KEY CAPABILITIES AND PRICING NOTES COVERED IN THIS MODULE INCLUDE:

1) Core Systems Manager Capabilities:

   Automation & Patch Manager: Executes runbooks and automates OS security patching across fleets

   Parameter Store: Stores configuration values and secrets (with up to 10,000 standard parameters in the free tier; advanced parameters incur usage charges)

   Inventory, Compliance Reporting & OpsCenter: Collects software metadata, audits compliance posture, and tracks operational issues

   Hybrid Support: Extends management beyond AWS EC2 to on-premises and multi-cloud nodes

2) Session Manager Highlights:

   Connects from the AWS Console, CLI (aws ssm start-session), or SDKs across Linux and Windows without opening port 22 or 3389

   Supports session logging to Amazon S3 or CloudWatch Logs and private port forwarding to internal apps or databases

   Carries no additional SSM charge on EC2 instances, though AWS introduced pay-as-you-go charges for Session Manager sessions and Run Command invocations on non-EC2 nodes effective September 30, 2026 (verify current regional pricing before budgeting)

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/6YDrDylBtnU
