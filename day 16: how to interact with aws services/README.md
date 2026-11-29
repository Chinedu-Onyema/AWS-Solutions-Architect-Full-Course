# How to Interact with AWS Services

# INTRODUCTION
There are three primary ways to interact with and provision AWS services: the AWS Management Console, AWS Software Development Kits (AWS SDKs), and the AWS Command Line Interface (AWS CLI). 
Each method supports different workflows, ranging from visual exploration and mobile monitoring to programmatic application integration and scripted automation.

AWS Management Console: Browser-based interface with service search, guided wizards, automated workflows, and a mobile app supporting multiple simultaneous identities for monitoring resources, viewing alarms, and checking billing.

AWS SDKs: Language-specific libraries and APIs (such as Boto3 for Python, alongside C++, Java, .NET, and others) that let applications interact with AWS services programmatically.

AWS CLI: Cross-platform terminal tool (and browser-based AWS CloudShell) using Bash/shell commands for fast, reproducible, scriptable management across AWS services, IAM credentials/roles, and multi-account profiles.

## GETTING STARTED AND CLI / SDK EXAMPLE
1) Inspect Working Directory and List S3 Buckets (AWS CLI):
   Check your current directory and list S3 buckets in your active region:
   <PRE>pwd</PRE>
   <PRE>aws s3 ls</PRE>

2) Configure Named Profiles for Multiple Accounts (AWS CLI):
   Set up separate profiles (such as `dev` and `prod`) to switch cleanly across AWS environments:

```bash
aws configure --profile dev
aws configure --profile prod
```

3) Query EC2 Instances in Different Output Formats (AWS CLI):
Retrieve EC2 instance details formatted as JSON (default), a human-readable table, or plain text:

```bash
aws ec2 describe-instances
aws ec2 describe-instances --output table
aws ec2 describe-instances --output text
```

4) Write Items to DynamoDB Using Boto3 (AWS SDK for Python):
Interact with Amazon DynamoDB from Python by inserting a single item or batch-writing multiple items:

```python
import boto3

dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table("YourTableName")

table.put_item(
    Item={
        "id": "123",
        "name": "John",
        "age": 30,
    }
)

with table.batch_writer() as batch:
  for item in items:
    batch.put_item(Item=item)
```

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/3jUaWw-Va6I
