# Creating an EC2 Instance Using the AWS CLI (AWS CloudShell)

## INTRODUCTION
Launching an Amazon EC2 instance through the AWS Command Line Interface (AWS CLI) inside AWS CloudShell gives you a pre-authenticated terminal environment ready to provision SSH keys, firewall rules, AMIs, and compute instances without setting up local CLI credentials first. 
Following a structured order, creating a key pair, configuring a security group, selecting an AMI, and launching the instance, makes EC2 provisioning repeatable and scriptable.

## KEY WORKFLOW STAGES COVERED IN THIS MODULE INCLUDE:

Key Pair Provisioning & Download: Generating an EC2 key pair (AWS_TUTORIAL.pem), restricting permissions (chmod 400), verifying its location in CloudShell, and downloading it locally via CloudShell Actions -> Downloads

Security Group & Ingress Rules: Retrieving the default VPC ID, creating tutorial_security_group, detecting your current public IP for single-IP (/32) SSH access on port 22, opening HTTP (80) and HTTPS (443) to 0.0.0.0/0, and verifying group rules

AMI Lookup & Instance Launch: Querying available Amazon AMI IDs and launching a tagged t3.micro instance (EC2_Tutorial) using your key pair and security group

## STEP-BY-STEP AWS CLI DEPLOYMENT INSTRUCTIONS

### STEP 1: Create, Verify, and Download an EC2 Key Pair

1) Generate the AWS_TUTORIAL key pair and save the private key to AWS_TUTORIAL.pem:
```
aws ec2 create-key-pair \
  --key-name AWS_TUTORIAL \
  --query 'KeyMaterial' \
  --output text > AWS_TUTORIAL.pem
```

2) List key pairs in the Region or inspect the specific key pair (press q to exit long pager output):
```
aws ec2 describe-key-pairs
aws ec2 describe-key-pairs --key-names AWS_TUTORIAL
```

3) Restrict key permissions and locate the file path in CloudShell:
```
chmod 400 AWS_TUTORIAL.pem
find . -name "AWS_TUTORIAL.pem"
```

4) To save AWS_TUTORIAL.pem onto your local computer, open Actions in the CloudShell toolbar, select Downloads, enter /home/cloudshell-user/AWS_TUTORIAL.pem (or AWS_TUTORIAL.pem), and click Download.


### STEP 2: Create a Security Group and Configure Ingress Rules

1) Retrieve your default VPC ID in the active Region and record it:
```
aws ec2 describe-vpcs --query "Vpcs[0].VpcId" --output text
```

2) Create the security group inside your target VPC and note the returned GroupId (replace the sample VPC ID with yours):
```
aws ec2 create-security-group \
  --group-name tutorial_security_group \
  --description "Security group for SSH (my IP) and HTTP/HTTPS access" \
  --vpc-id vpc-09b4e0f22a1ac28c8
```

3) Look up your current public IP address so you can scope SSH to a /32 CIDR block:
```
   curl -s https://checkip.amazonaws.com
```

4) Authorize inbound SSH (22) from your IP only, and HTTP (80) and HTTPS (443) from 0.0.0.0/0 (replace sg-0b1d230acd39eb6b7 and the /32 IP with your values):
```
aws ec2 authorize-security-group-ingress \
  --group-id sg-0b1d230acd39eb6b7 \
  --protocol tcp \
  --port 22 \
  --cidr 13.48.249.51/32

aws ec2 authorize-security-group-ingress \
  --group-id sg-0b1d230acd39eb6b7 \
  --protocol tcp \
  --port 80 \
  --cidr 0.0.0.0/0

aws ec2 authorize-security-group-ingress \
  --group-id sg-0b1d230acd39eb6b7 \
  --protocol tcp \
  --port 443 \
  --cidr 0.0.0.0/0
```

5) Verify the security group and its configured rules:
```
aws ec2 describe-security-groups --group-ids sg-0b1d230acd39eb6b7
```

### STEP 3: Look Up an AMI ID and Launch the EC2 Instance

1) Query for matching Amazon Linux images and copy the ImageId from the output (note that the module heading references Amazon Linux 2023 while the filter in the CLI snippet uses amzn2-ami-hvm-*-x86_64-gp2):
```
aws ec2 describe-images \
  --owners amazon \
  --filters "Name=name,Values=amzn2-ami-hvm-*-x86_64-gp2" \
  --query "Images[*].[ImageId,Name]" \
  --output text | sort -k2 | tail -1
```

2) Launch a t3.micro EC2 instance tagged as EC2_Tutorial using your key pair and security group (replace ami-0009f0c4964e4e0f9 with your target AMI ID):
```
aws ec2 run-instances \
  --image-id ami-0009f0c4964e4e0f9 \
  --instance-type t3.micro \
  --key-name AWS_TUTORIAL \
  --security-groups tutorial_security_group \
  --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=EC2_Tutorial}]' \
  --count 1
```

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/C0dn5els_U4

