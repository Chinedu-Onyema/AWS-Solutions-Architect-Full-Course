# Amazon Relational Database Service (RDS)

## INTRODUCTION
Amazon Relational Database Service (Amazon RDS) lets you provision, operate, and scale relational databases in the cloud while AWS handles routine administrative tasks such as hardware provisioning, patching, automated backups, and recovery. New AWS accounts receive a 6-month Free Tier allowance covering up to 750 hours per month of db.t2.micro or db.t3.micro database instances and 20 GB of storage.

## KEY CONCEPTS AND ARCHITECTURAL CAPABILITIES COVERED IN THIS MODULE INCLUDE:
1) Core RDS Configuration Groups.
   Parameter Group: Engine-level settings and tuning parameters (such as max connections, memory, and cache)
   Subnet Group: A set of subnets across Availability Zones inside your VPC where RDS instances are placed and can fail over
   Option Group: Optional database engine add-ons and features (such as auditing or plugins)

2) High Availability & Scalability.
   Multi-AZ High Availability: Maintains an active primary instance and a synchronously replicated standby replica in another Availability Zone with automatic failover
   Vertical & Horizontal Scaling: Scales instance compute/memory up or down (such as db.t3.micro to db.m5.large) or adds asynchronously replicated Read Replicas across AZs or Regions for read-heavy workloads

3) Console Provisioning & SQL Client Connectivity: Walks through creating a security group, launching a Free Tier MySQL instance (tutorialdatabase-1 on gp3 storage), connecting from MySQL Workbench via the RDS endpoint, and creating a database and table.

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/gzvmQxo0vNg

## DEPLOYMENT AND CONNECTION INSTRUCTIONS

Create an Amazon RDS instance:
#### use the link: https://youtu.be/j9A63Bbj4dA and follow the deployment steps provided below.

### STEP 1: Create a Security Group for Database Access.

In the AWS Management Console, create a security group named db_connect_example (note that the lab specifies All traffic from Anywhere-IPv4 for inbound rules and default outbound rules, though restricting source CIDRs/ports is recommended in production) and save it.

### STEP 2: Launch the Amazon RDS MySQL Instance.

1) Open Amazon RDS in the AWS Management Console, select Databases in the left navigation pane, and choose Full configuration.

2) Under Engine options, select MySQL and choose a compatible engine version (for example, 8.0.40).

3) Under Templates, select Free tier.

4) Set DB instance identifier to tutorialdatabase-1 and Master username to admin.

5) Under Credentials management, select Self managed and choose Auto generate a password (or enter your own) and record the password securely.

6) Under Storage, select General Purpose SSD (gp3) for lower cost.

7) Under Connectivity:
  
   Choose Don't connect to an EC2 compute resource

   Select your target VPC (custom or default)

   Set Public access to Yes (as configured in this lab for external/on-premises client connectivity)

   Attach the db_connect_example security group under VPC security group (firewall)

8) Under Additional configuration, uncheck Enable automated backup, Enable encryption, and optional cost-incurring boxes as instructed for the lab, keep remaining defaults, and click Create database.

9) Click View connection details to copy and securely store the generated master password, and wait until the database status becomes Available.

10) Open the tutorialdatabase-1 instance details page, navigate to Connectivity & security, and copy the database Endpoint URL.


### STEP 3: Connect with MySQL Workbench and Run SQL Commands

1) Open MySQL Workbench and click + next to MySQL Connections to create a new connection.

2) Set the connection name (for example, myrdsconnection), paste the RDS Endpoint URL into Hostname, set Username to admin, click Store in Vault to save your RDS password, test the connection, and save.

3) Open myrdsconnection to launch a query tab, then execute the SQL statements to create and initialize the database and table:
```
CREATE DATABASE exampledb;
USE exampledb;

CREATE TABLE employees_directory (
  emp_id INT,
  emp_name VARCHAR(255)
);
```

