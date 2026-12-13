# Building an Employee Directory Flask Application with EC2, S3, and DynamoDB

## INTRODUCTION

Hosting a multi-service Python Flask application on Amazon EC2 backed by Amazon S3 and Amazon DynamoDB demonstrates how compute, object storage, and NoSQL persistence work together in an end-to-end cloud workflow in Europe (Stockholm) eu-north-1. In this lab walkthrough, the application stores uploaded employee photos in an S3 bucket and saves employee records in a DynamoDB table using an EC2 IAM instance profile and bucket policy.

## KEY ARCHITECTURAL COMPONENTS AND WORKFLOW STAGES COVERED IN THIS MODULE INCLUDE:

1) IAM Role & Bucket Policy Permissions.

   Creates an EC2 role (Employee_directory_EC2_S3_DYDB_role) with AmazonS3FullAccess and AmazonDynamoDBFullAccess policies

   Configures an S3 bucket policy granting s3:* access to the role ARN across the bucket and its objects (replacing sample account IDs/bucket names with your own)

2) S3 Storage & DynamoDB Table Setup
  
   Creates general-purpose bucket my-photo-albums-123 with ACLs disabled, public access blocked, versioning disabled for the lab, and SSE-S3 encryption enabled

   Creates DynamoDB table Employees with partition key id and default table settings

3) EC2 Provisioning, User Data Automation & Verification

   Launches EMPLOYEE_APPLICATION (t3.micro, Amazon Linux 2023 kernel-6.1 or kernel-6.12) with key pair EMPLOYEE_APP, security group rules for SSH (My IP), HTTP (Anywhere), and HTTPS (Anywhere), and the IAM instance profile attached

   Uses a User Data bash script to install dependencies, download and extract FlaskApp.zip, export runtime environment variables, and launch the Flask app on port 80, then verifies records in DynamoDB and uploaded photos in S3 before stopping the instance

## STEP-BY-STEP DEPLOYMENT AND VERIFICATION INSTRUCTIONS

### STEP 1: Create the IAM Role for EC2

1) Open the AWS Management Console, navigate to IAM -> Roles, and click Create role.

2) Select AWS service under Trusted entity type, choose EC2 under Use case, and click Next.

3) Search for and select AmazonS3FullAccess, then search for and select AmazonDynamoDBFullAccess, and click Next.

4) Name the role Employee_directory_EC2_S3_DYDB_role, review the configuration, and click Create role.

5) Open the created role to view its details and note its ARN.

### STEP 2: Create the S3 Bucket and Configure Its Bucket Policy

1) Open Amazon S3 in the AWS Management Console and click Create bucket.

2) Choose General purpose and enter the bucket name my-photo-albums-123 (or your own globally unique bucket name).   

3) Configure the remaining bucket settings for this lab:

   Object Ownership: ACLs disabled (recommended)
   
   Block Public Access settings for this bucket: Block all public access enabled
   
   Bucket Versioning: Disable (enable in production environments for recovery from accidental deletes/overwrites)
   
   Default encryption: Server-side encryption with Amazon S3 managed keys (SSE-S3) with Bucket Key disabled

4) Click Create bucket.
  
5) Open the bucket, go to Permissions -> Bucket policy -> Edit, paste the policy updated with your own role ARN and bucket ARN (replacing the sample account ID/bucket name from the lab), and click Save changes:

### Step 3: Create the DynamoDB Table

1. Open Amazon DynamoDB in the AWS Management Console and click Create table.
   
2. Set Table name to `Employees` and Partition key to `id`.

3. Keep Table settings at default and click Create table

### Step 4: Launch the EC2 Instance with User Data Automation

1. Ensure your AWS Management Console Region is set to Europe (Stockholm) `eu-north-1`.

2. Navigate to EC2 and click Launch instance.

3. Set the instance Name to `EMPLOYEE_APPLICATION` and select an Amazon Linux 2023 AMI (`kernel-6.1` or `kernel-6.12`).

4. Choose `t3.micro` as the Instance type.

5. Under Key pair (login), create a new RSA `.pem` key pair named `EMPLOYEE_APP` and save the downloaded private key file securely.

6. Under Network settings, click Edit, choose Create security group, and configure inbound rules for SSH (`My IP`), HTTP (`Anywhere`), and HTTPS (`Anywhere`).

7. Expand Advanced details, attach `Employee_directory_EC2_S3_DYDB_role` under IAM instance profile, and paste the following User data script (updating `PHOTOS_BUCKET` and `AWS_DEFAULT_REGION` if you use a different bucket or Region):

8. Click Launch instance

### Step 5: Test the Application, Verify Data, and Clean Up

1. On the Instances page, wait until `EMPLOYEE_APPLICATION` is Running and has passed health/status checks, then open `http://<YOUR_PUBLIC_IPV4>` in a browser.

2. Click Add, enter sample employee details and upload a photo, and save the record.

3. Check Amazon S3 -> `my-photo-albums-123` to confirm the uploaded photo appears, and check Amazon DynamoDB -> `Employees` -> Explore table items to confirm the employee entry was persisted.

4. When finished testing, stop the `EMPLOYEE_APPLICATION` instance to avoid ongoing compute charges.

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/-wCX7lDz4AM
