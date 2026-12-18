# Hosting an NGINX Server on EC2 and Connecting via Session Manager

## INTRODUCTION

Hosting a static NGINX web server on an Amazon EC2 instance and connecting through AWS Systems Manager Session Manager demonstrates keyless, browser-based server administration without opening SSH port 22 or managing .pem key pairs. In this lab walkthrough, EC2 User Data bootstraps and serves a custom HTML page from /usr/share/nginx/html/index.html while an IAM instance profile registers the node as a managed instance for Session Manager.

## STEP-BY-STEP DEPLOYMENT & VERIFICATION INSTRUCTIONS

### STEP 1: Create the IAM Role for Session Manager

1) Open the AWS Management Console, go to IAM -> Roles, and click Create role.

2) Select AWS service under Trusted entity type, choose EC2 under Use case, and click Next.

3) Search for and check both AmazonSSMManagedInstanceCore and AmazonSSMFullAccess, then click Next.

4) Name the role webserver_role and click Create role.

### STEP 2: Launch the EC2 Instance Without a Key Pair

1) Open EC2 in your chosen Region and click Launch instance.

2) Name the instance mywebserver and choose a Free Tier-eligible Amazon AMI.

3) Select t2.micro or t3.micro as the Instance type.

4) Under Key pair (login), choose Proceed without key pair (not recommended) so SSH access is not required.

5) Under Network settings, click Edit, remove any default SSH inbound rule, add a HTTP rule (port 80) with source Anywhere, and set the security group description to mywebserverSG.

6) Expand Advanced details, set IAM instance profile to webserver_role, and paste the following User data script:7. Click **Launch instance**.

### STEP 3: Connect via Session Manager, Verify, and Clean Up

1) Select `mywebserver` on the **Instances** page, click **Connect -> Session Manager**, and click **Connect**.
  
2) Confirm NGINX installation and bootstrap logs:

```bash
nginx -v
sudo cat /var/log/cloud-init-output.log
```

3) Verify local HTTP serving and service status:

```bash
curl http://127.0.0.1
curl http://localhost
sudo systemctl status nginx
```

4) Copy the instance **Public IPv4 address** (for example, `[http://13.53.71.103](http://13.53.71.103)`) and open it in a browser to confirm the page renders.
   
5) Test stopping NGINX and refreshing the browser to confirm downtime, then stop the `mywebserver` EC2 instance to avoid ongoing charges:

```bash
sudo systemctl stop nginx
```

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/GNvJJ_WuGoo
