# Cloning a GitHub Repository and Accessing EC2 Remotely via SSH

## INTRODUCTION
Connecting to an Amazon EC2 instance over SSH and cloning a GitHub repository demonstrates how to deploy and preview a static website on a remote Linux host using Python's built-in HTTP server. In this walkthrough, AWS CloudShell holds the key pair for remote access, Git is installed on demand when cloning fails, and the repository's static files are served on port 8000 before cleaning up the instance.

## STEP-BY-STEP DEPLOYMENT & VERIFICATION INSTRUCTIONS

### STEP 1: Launch the EC2 Instance and Configure Inbound Rules

1) Open EC2 in the AWS Management Console, name your instance, and create an RSA key pair (such as AWS_TUTORIAL.pem).

2) Configure security group inbound rules for:

   HTTP (80) from anywhere

   HTTPS (443) from anywhere

   SSH (22) from anywhere (restrict to your IP in production)

   Custom TCP (8000) to allow serving the Python HTTP server

3) Launch the instance and wait until it passes status checks.

### STEP 2: Upload the Key Pair to CloudShell and Connect via SSH

1) Select the instance on the Instances page, click Connect -> SSH client to note your exact connection command, and open AWS CloudShell.

2) Upload AWS_TUTORIAL.pem to CloudShell, verify it exists, restrict file permissions, and SSH into the instance (replace the example DNS host with yours):

<PRE>ls</PRE>
<PRE>chmod 400 "AWS_TUTORIAL.pem"</PRE>
<PRE>ssh -i "AWS_TUTORIAL.pem" ec2-user@ec2-13-60-54-50.eu-north-1.compute.amazonaws.com</PRE>

### STEP 3: Install Git, Clone the Repository, and Serve the Static Site

1) Verify Python 3, attempt to clone the repository over HTTPS, and install git if git: command not found occurs:
```
python3 --version
git clone https://github.com/Chinedu-Onyema/personal-website.git
sudo yum install git -y
git clone https://github.com/Chinedu-Onyema/personal-website.git
```

2) Navigate into the cloned repository and website subdirectory (such as chinedu-onyema-website) to confirm index.html is present:
```
ls
cd personal-website
ls
cd chinedu-onyema-website
ls
```

3) Start the Python HTTP server on port 8000 (use top in a separate check if you need to inspect running processes):

<PRE>python3 -m http.server 8000</PRE>

4) Open http://<YOUR_PUBLIC_IPV4>:8000 in a browser (for example, [http://13.60.54.50:8000](http://13.60.54.50:8000)) to verify the site.

### STEP 4: Stop the Server, Exit, and Clean Up

1) Press Ctrl+C to stop the HTTP server, exit SSH, and delete/terminate the EC2 instance:

<PRE>exit</PRE>

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/yf9yfuNVgs0
