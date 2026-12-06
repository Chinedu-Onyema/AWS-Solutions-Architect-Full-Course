# Creating a Custom VPC and Launching an EC2 Instance in the AWS Management Console

## INTRODUCTION
Provisioning a custom Amazon Virtual Private Cloud (VPC) and launching an Amazon EC2 instance inside a public subnet gives you hands-on control over network boundaries, Availability Zone placement, storage sizing, and firewall rules through the AWS Management Console. 
In this lab walkthrough, you create a custom multi-AZ VPC in the Asia Pacific (Seoul) ap-northeast-2 Region with an S3 VPC endpoint and no NAT Gateway, then launch a free-tier Amazon Linux EC2 instance into a public subnet with scoped inbound security group rules.

## KEY ASPECTS COVERED ACROSS THESE TWO CONSOLE LABS INCLUDE:

### Custom Multi-AZ VPC Setup (ap-northeast-2)

Uses the VPC and more workflow to generate resources named Creating_A_VPC with IPv4 CIDR 192.168.1.0/24 (and no IPv6 CIDR block) and default tenancy

Configures 2 Availability Zones (noting the PDF's example labels apne2-az3 / ap-northeast-2a and ap-northeast-2d), sets NAT gateway to None, and attaches an S3 VPC endpoint

Lets you compare the custom VPC setup against AWS's default VPC

### EC2 Deployment & Security Group Rules

Launches an instance named my_ec2_instance_in_seoul using an Amazon Linux 2023 AMI (kernel-6.1 or kernel-6.12) and t2.micro instance type

Generates and saves a new key pair (ec2_seoul_key_pair) and places the instance inside public subnet Creating_A_VPC-subnet-public2-ap-northeast-2d

Configures a security group (secure_my_ec2_in_seoul) with inbound rules for SSH (port 22, My IP), HTTP (port 80, Anywhere), HTTPS (port 443, Anywhere), and MYSQL/Aurora (port 3306, My IP), alongside an 8 GiB (1x) gp2 root volume.


## STEP-BY-STEP CONSOLE DEPLOYMENT INSTRUCTIONS

#### PART 1: Create a Custom VPC (Creating_A_VPC) in Seoul (ap-northeast-2)

1) Sign in to the AWS Management Console and switch the Region to Asia Pacific (Seoul) ap-northeast-2.

2) Search for VPC, open the VPC dashboard, and click Create VPC.

3) Under settings, choose VPC and more and enter Creating_A_VPC for the name/auto-generated resource prefix.

4) Set the IPv4 CIDR block to 192.168.1.0/24 and select No IPv6 CIDR block.

5) Keep Tenancy set to Default.

6) Set Number of Availability Zones to 2, and customize the Availability Zones as indicated in the lab (apne2-az3 / ap-northeast-2a for the first AZ and ap-northeast-2d for the second AZ).

7) Leave subnet CIDR customization optional/default as needed, set NAT gateway to None, and set VPC endpoints to S3.

8) Click Create VPC, monitor the creation workflow, click View VPC, and compare your custom VPC against the default VPC in the Region.

#### PART 2: Launch an EC2 Instance Inside the Custom VPC

1) Confirm you are still in Asia Pacific (Seoul) ap-northeast-2, search for EC2, and click Launch instance.

2) Name the instance my_ec2_instance_in_seoul.

3) Under Application and OS Images (Amazon Machine Image), choose Amazon Linux (Amazon Linux 2023 kernel-6.1 AMI or Amazon Linux 2023 kernel-6.12 AMI, Free Tier eligible).

4) Select t2.micro as the Instance type (Free Tier eligible).

5) Under Key pair (login), click Create new key pair, name it ec2_seoul_key_pair, create it, and save the downloaded private key file to a safe folder on your computer.

6) Under Network settings, click Edit and configure:
   VPC: Select Creating_A_VPC
   Subnet: Select public subnet Creating_A_VPC-subnet-public2-ap-northeast-2d
   Firewall (security groups): Choose Create security group, name it secure_my_ec2_in_seoul, and set a descriptive note (for example, secure_my_ec2_in_seoul created 2025-08-19T14:15:26.856Z)

7) Add the four inbound security group rules (note that the PDF phrasing refers to configuring four inbound rules on the security group):
   SSH (port 22): Source My IP — "Only those using this computer can SSH into this EC2 instance"
   HTTP (port 80): Source Anywhere (0.0.0.0/0) — "Enable users who do not use a secure link. They will be directed to port 443"
   HTTPS (port 443): Source Anywhere (0.0.0.0/0) — "Enable users to directly connect to our EC2 instance; they do not need to be redirected"
   MYSQL/Aurora (port 3306): Source My IP — "Enable users to directly connect to our EC2 instance; they do not need to be redirected"

8) Under Configure storage, set 1x volume to 8 GiB and volume type to gp2.

9) Keep Number of instances set to 1, optionally inspect Preview code to view the generated launch template/code, and click Launch instance.

10) Open the Instances view to verify my_ec2_instance_in_seoul is running; when finished testing, select the instance and choose Instance state -> Stop instance to avoid ongoing compute charges.

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/w-YUsAO2o-8

