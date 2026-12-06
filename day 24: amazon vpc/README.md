# Amazon Virtual Private Cloud (VPC)

## INTRODUCTION
Amazon Virtual Private Cloud (VPC) lets you provision a logically isolated virtual network inside AWS where you define IP address ranges, subnets, routing, gateways, and security controls. 
While AWS provides a default VPC in every Region (172.31.0.0/16 with one subnet per Availability Zone, an attached Internet Gateway, route tables, and a default security group) and charges no fees for core VPC networking structures themselves, billing applies to resources and traffic inside or across them, you can also build custom VPC architectures tailored to application and database isolation.

## KEY CONCEPTS AND ARCHITECTURAL DISTINCTIONS COVERED IN THIS MODULE INCLUDE:

### Core VPC Components

VPC & CIDR Block: Your isolated virtual network and its IP address range

Subnet: A segmented slice of a VPC (public or private) where resources such as EC2 instances reside

Internet Gateway: Connects your VPC to the public internet

Route Table: Directs how network traffic is routed across subnets and gateways

Security Group & Network ACL: Instance-level stateful firewall rules and subnet-level traffic filtering

NAT Gateway: Enables outbound internet access for resources in private subnets while preventing unsolicited inbound traffic from the internet


### Services Inside vs. Outside a VPC

Inside a VPC / Subnet: Networking-dependent workloads and components such as EC2, RDS, ElastiCache, ECS/EKS tasks and pods, Load Balancers, NAT Gateways, and VPC Endpoints

Outside a VPC by Default: Global or managed services that do not require a VPC to operate, such as S3, DynamoDB, SNS, SQS, CloudFront, Route 53, IAM, STS, CloudWatch, and CloudTrail

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/rCCv-hwHBQE


