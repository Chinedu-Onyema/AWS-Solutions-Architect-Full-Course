# Components of a Virtual Private Cloud (VPC)

## INTRODUCTION

Building custom, secure cloud networks on AWS requires understanding how VPC components define IP address space, connect to external networks or on-premises environments, isolate workloads into subnets, control traffic flow, and route packets across tiers. 
Rather than placing resources directly into a VPC CIDR block, architects carve a VPC CIDR into AZ-scoped subnets and pair gateways, route tables, Network ACLs, and Security Groups to enforce isolation and connectivity.

## KEY NETWORKING COMPONENTS AND RULES COVERED IN THIS MODULE INCLUDE:

### CIDR Blocks & Usable IP Capacity

Defines the IP address range for a VPC (e.g., 10.0.0.0/16 = 65,536 IPs; 192.168.1.0/24 = 256 IPs; 172.16.0.0/12 = over 1 million IPs) and subdivides it into smaller subnet CIDRs (up to 200 subnets per VPC)

AWS reserves 5 IP addresses in every subnet (network address, VPC router, DNS, AWS future use, and broadcast address), leaving 251 usable IPs in a /24, 4,091 in a /20, and 11 in a /28

Resources such as EC2 and RDS live inside AZ-specific subnets rather than directly on the VPC CIDR block to support AZ placement, granular routing, and tier security boundaries

### Connectivity Gateways & Hybrid Links

Internet Gateway (IGW): Enables inbound and outbound internet access for resources in subnets with a route to the IGW

Virtual Private Gateway (VGW): Connects a VPC privately over an encrypted VPN tunnel to an on-premises data center/private network

AWS Direct Connect: Provides a dedicated private fiber connection between on-premises infrastructure and AWS, bypassing the public internet

### Subnets (Public vs. Private)

Public Subnet: Has a route to an Internet Gateway for internet-facing workloads (such as web servers)

Private Subnet: Has no route to an Internet Gateway, keeping internal resources (such as databases) isolated from direct public internet access while allowing communication within the VPC

### Network ACLs vs. Security Groups

Network ACL (NACL): Subnet-level virtual firewall using stateless packet filtering (evaluating both inbound and outbound traffic independently); default NACLs allow all traffic by default, custom NACLs deny by default until rules are added, and every NACL ends with an explicit deny rule

Security Group (SG): Instance-level virtual firewall using stateful packet filtering (remembering outbound/inbound session state for return traffic); denies all inbound traffic by default and allows all outbound traffic by default

### Route Tables

Directs traffic based on destination IP ranges, such as keeping intra-VPC traffic on the local route, forwarding 0.0.0.0/0 internet traffic from a public subnet to an Internet Gateway (igw-...), or routing to a VPN Gateway, Transit Gateway, VPC peering connection, or VPC Endpoint


### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/HpJv39uppdw
