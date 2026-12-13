# Building an Employee Directory Flask Application with EC2, S3, and DynamoDB Using the AWS CLI

# INTRODUCTION

Deploying a Python Flask application on Amazon EC2 backed by Amazon S3 and Amazon DynamoDB via the AWS CLI (such as inside AWS CloudShell) provides an automated, repeatable way to provision IAM roles, instance profiles, storage, NoSQL tables, firewall rules, and compute resources in Europe (Ireland) eu-west-1. In this lab walkthrough, the application stores uploaded employee photos in an S3 bucket and persists employee records in a DynamoDB table using an EC2 instance profile and a User Data bootstrap script.

## KEY PROVISIONING STAGES COVERED IN THIS CLI MODULE INCLUDE:

1) IAM Role, Policies & Instance Profile

   Creates an EC2 trust policy (trust_policy.json) allowing ec2.amazonaws.com to assume the role (sts:AssumeRole)

   Creates role EMPLOYEE_EC2_S3_DDB_ROLE, attaches AmazonS3FullAccess and AmazonDynamoDBFullAccess, and binds it to instance profile EMPLOYEE_EC2_S3_DDB_InstanceProfile

2) S3 Bucket & DynamoDB Table

   Creates an S3 bucket in eu-west-1 with LocationConstraint set to eu-west-1 and creates a pay-per-request DynamoDB table named Employees with partition key id (S)

3) User Data, AMI Lookup, Security Group & EC2 Launch
  
   Prepares employee_user_data.sh to install packages, fetch and extract FlaskApp.zip, configure environment variables, and run Flask on port 80

4) Looks up an Amazon Linux AMI in eu-west-1, creates security group employees_security_group with single-IP (/32) SSH (22) plus 0.0.0.0/0 HTTP (80) and HTTPS (443), and launches a tagged t2.micro instance (APP_FOR_EMPLOYEES)

## STEP-BY-STEP AWS CLI DEPLOYMENT INSTRUCTIONS

### STEP 1: Create the EC2 Trust Policy, IAM Role, Policies, and Instance Profile

1) Switch your AWS Management Console/CloudShell context to Europe (Ireland) eu-west-1, create trust_policy.json, save it (Ctrl+O, Enter, Ctrl+X in nano), and optionally locate or download it via CloudShell Actions -> Download file:

   <PRE>nano trust_policy.json</PRE>

2) Create the EMPLOYEE_EC2_S3_DDB_ROLE role using the local trust policy file:
```
aws iam create-role \
  --role-name EMPLOYEE_EC2_S3_DDB_ROLE \
  --assume-role-policy-document file://trust_policy.json
```

3) Attach AmazonS3FullAccess and AmazonDynamoDBFullAccess to the role:
```
aws iam attach-role-policy \
  --role-name EMPLOYEE_EC2_S3_DDB_ROLE \
  --policy-arn arn:aws:iam::aws:policy/AmazonS3FullAccess

aws iam attach-role-policy \
  --role-name EMPLOYEE_EC2_S3_DDB_ROLE \
  --policy-arn arn:aws:iam::aws:policy/AmazonDynamoDBFullAccess
```

4) Create the EMPLOYEE_EC2_S3_DDB_InstanceProfile instance profile and add the role to it:
```
aws iam create-instance-profile \
  --instance-profile-name EMPLOYEE_EC2_S3_DDB_InstanceProfile

aws iam add-role-to-instance-profile \
  --instance-profile-name EMPLOYEE_EC2_S3_DDB_InstanceProfile \
  --role-name EMPLOYEE_EC2_S3_DDB_ROLE
```

### STEP 2: Create the S3 Bucket and DynamoDB Table

1) Create an S3 bucket in eu-west-1 (use a globally unique bucket name and match it in your User Data script):
```
aws s3api create-bucket \
  --bucket my-photo-album-cli-bucket-1400 \
  --region eu-west-1 \
  --create-bucket-configuration LocationConstraint=eu-west-1
```

2) Create the Employees DynamoDB table with partition key id (S) and PAY_PER_REQUEST billing mode in eu-west-1:
```
aws dynamodb create-table \
  --table-name Employees \
  --attribute-definitions AttributeName=id,AttributeType=S \
  --key-schema AttributeName=id,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST \
  --region eu-west-1
```

### STEP 3: Create the User Data Script, Look Up an AMI, and Configure a Security Group

1) Create employee_user_data.sh (make sure PHOTOS_BUCKET matches your created bucket name and AWS_DEFAULT_REGION matches your target Region):

   <PRE>nano employee_user_data.sh</PRE>

2) Query for a matching x86_64 HVM Amazon AMI in eu-west-1 and note the returned ImageId (check the AMI name filter if you specifically target Amazon Linux 2023):
```
aws ec2 describe-images \
  --owners amazon \
  --filters "Name=name,Values=al2023-ami-2023*" "Name=architecture,Values=x86_64" "Name=virtualization-type,Values=hvm" \
  --query 'Images | sort_by(@, &CreationDate)[-1].[ImageId,Name,CreationDate]' \
  --output table \
  --region eu-west-1
```

3) Retrieve your default VPC ID in the current Region and create the employees_security_group security group (replace the sample VPC ID with your own):
```
aws ec2 describe-vpcs --query "Vpcs[0].VpcId" --output text

aws ec2 create-security-group \
  --group-name employees_security_group \
  --description "Security group for SSH (my IP) and HTTP/HTTPS access" \
  --vpc-id vpc-07af04d6ff38323ef
```

4) Fetch your current public IP and add ingress rules for SSH (22) from your /32 IP, HTTP (80) from 0.0.0.0/0, and HTTPS (443) from 0.0.0.0/0, then verify the security group rules (replace the sample security group ID and IP with yours):
```
curl -s https://checkip.amazonaws.com

aws ec2 authorize-security-group-ingress \
  --group-id sg-00dcf498ffcc42256 \
  --protocol tcp \
  --port 22 \
  --cidr 3.255.231.240/32

aws ec2 authorize-security-group-ingress \
  --group-id sg-00dcf498ffcc42256 \
  --protocol tcp \
  --port 80 \
  --cidr 0.0.0.0/0

aws ec2 authorize-security-group-ingress \
  --group-id sg-00dcf498ffcc42256 \
  --protocol tcp \
  --port 443 \
  --cidr 0.0.0.0/0

aws ec2 describe-security-groups --group-ids sg-00dcf498ffcc42256
```

### STEP 4: Launch the EC2 Instance and Access the Application

1) Launch the t2.micro instance tagged APP_FOR_EMPLOYEES with the instance profile, User Data script, and security group (replace ami-0870af38096a5355b and sg-00dcf498ffcc42256 with your AMI ID and security group ID):
```
aws ec2 run-instances \
  --image-id ami-0870af38096a5355b \
  --instance-type t2.micro \
  --iam-instance-profile Name="EMPLOYEE_EC2_S3_DDB_InstanceProfile" \
  --user-data file://employee_user_data.sh \
  --security-group-ids sg-00dcf498ffcc42256 \
  --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=APP_FOR_EMPLOYEES}]' \
  --count 1
```

2) Once the instance is running, copy its Public IPv4 address and open http://<YOUR_PUBLIC_IPV4> in a browser (for example, [http://51.20.184.25](http://51.20.184.25)) to view and test the application.

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/NNvwhMLkuFw

