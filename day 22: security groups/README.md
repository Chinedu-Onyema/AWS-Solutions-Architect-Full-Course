# EC2 Security Groups and Multiple Security Group Design

## INTRODUCTION

An Amazon EC2 Security Group acts as an instance-level virtual firewall that filters inbound (incoming) and outbound (outgoing) network traffic by protocol, port, and source/destination. 
Rather than stuffing every rule into a single monolithic security group, splitting access rules across multiple security groups, such as one for SSH administration, one for HTTP/HTTPS web traffic, and one for database connections, keeps policies clean, modular, and easy to manage.

## KEY SECURITY GROUP CONCEPTS AND SOURCE OPTIONS COVERED IN THIS MODULE INCLUDE:

#### Benefits of Multiple Security Groups.

Reusability: Share a single security group (such as an SSH access group) across multiple EC2 instances instead of recreating rules repeatedly.

Separation of Concerns: Isolate rules by function, for example, admin SSH (port 22), public web traffic (ports 80/443), and database access (port 3306) from application servers.

Flexibility: Attach or detach security groups on instances later without modifying unrelated rule sets.


#### Traffic Source Options & Best Practices.

My IP: Restricts access to your current detected IP address, recommended for administrative access like SSH (port 22).

Anywhere (0.0.0.0/0): Permits traffic from any IP address, appropriate only for public-facing services like HTTP/HTTPS websites, and unsafe for SSH or database ports.

Custom: Targets a specific IP, CIDR range (such as 203.0.113.0/24), or another security group, ideal for controlled service-to-service access such as app servers connecting to a database.

#### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/-S_9YqW_7gk
