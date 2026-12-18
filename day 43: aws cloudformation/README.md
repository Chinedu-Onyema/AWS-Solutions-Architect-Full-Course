# AWS CloudFormation

## INTRODUCTION

AWS CloudFormation is an Infrastructure as Code (IaC) service that provisions, updates, and manages AWS infrastructure declaratively from JSON or YAML templates with no separate service charge beyond the underlying AWS resources created. It automates repeatable deployments across environments, resolves resource dependencies, supports change sets for pre-deployment previews, and rolls back stacks on failure.

## KEY CONCEPTS, BENEFITS, AND EXTENDED FEATURES COVERED IN THIS MODULE INCLUDE:

1) Core Components:

   Template: JSON or YAML blueprint defining infrastructure and dependencies

   Stack: Logical unit grouping resources created and managed together

   Resources: AWS services provisioned by the stack (such as AWS::S3::Bucket, AWS::EC2::Instance, or AWS::RDS::DBInstance)

   Parameters: Deployment-time inputs with constraints/defaults (such as Environment or InstanceType)

   Outputs: Exported values surfaced after deployment (such as bucket names, ARNs, endpoints, or IDs)

2) Operational Benefits:

   Reduces manual console errors, speeds up repeatable provisioning, keeps environments consistent, aids disaster recovery, and enables Git/CI/CD version control

3) Extended Features:

   DeletionPolicy: Controls stack-deletion behavior (Delete by default, Retain, or Snapshot) to safeguard stateful resources like RDS instances


## DEPLOYMENT GUIDE:

Use the GitHub repository link for step-by-step deployment instructions and materials: https://github.com/Chinedu-Onyema/cloudformation-stack-for-flask-app-infra-console-version.git

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/fohaBoigVoE
