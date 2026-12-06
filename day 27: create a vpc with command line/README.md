# Creating a VPC Using the AWS CLI in Canada Central (ca-central-1)

## INTRODUCTION
Provisioning an Amazon Virtual Private Cloud (VPC) via the AWS Command Line Interface (AWS CLI) enables repeatable, scriptable network setup tailored to regional data residency and workload sizing requirements. 
In this scenario for a Canadian e-commerce start-up serving North American traffic under Canadian data governance rules, you use task decomposition to build a small VPC in Canada Central (ca-central-1), enable DNS resolution and hostnames, create a subnet, attach an Internet Gateway, and configure a custom route table for internet routing.

## KEY NETWORKING STEPS COVERED IN THIS CLI MODULE INCLUDE:

VPC & Name Tagging: Provisioning a 10.0.0.0/24 VPC (256 IP addresses) in ca-central-1 and tagging it with Name=start_up_VPC

DNS Configuration: Enabling DNS support and DNS hostnames on the VPC so domain names resolve and EC2 instances receive human-readable DNS hostnames

Subnet & Internet Gateway: Creating a 10.0.0.0/28 subnet (16 IP addresses) in Availability Zone ca-central-1d, creating an Internet Gateway, and attaching it to the VPC

Custom Route Table & Association: Creating a dedicated route table, adding a default 0.0.0.0/0 route pointing to the Internet Gateway, and associating the route table with the subnet

## STEP-BY-STEP AWS CLI DEPLOYMENT INSTRUCTIONS

#### STEP 1: Create the VPC and Tag It

1) Create a 10.0.0.0/24 VPC in the ca-central-1 Region and record the returned VpcId:
```
aws ec2 create-vpc \
  --cidr-block 10.0.0.0/24 \
  --region ca-central-1
```

2) Apply a Name tag (start_up_VPC) to your VPC ID:
```
aws ec2 create-tags \
  --resources vpc-00f23a771924c6de0 \
  --tags Key=Name,Value=start_up_VPC
```

#### STEP 2: Enable DNS Support and DNS Hostnames

1) Enable DNS support on the VPC:
```
aws ec2 modify-vpc-attribute \
  --vpc-id vpc-00f23a771924c6de0 \
  --enable-dns-support
```

2) Enable DNS hostnames on the VPC:
```
aws ec2 modify-vpc-attribute \
  --vpc-id vpc-00f23a771924c6de0 \
  --enable-dns-hostnames
```

#### STEP 3: Create a Subnet and Attach an Internet Gateway

1) Create a 10.0.0.0/28 subnet in Availability Zone ca-central-1d and record the returned SubnetId:
```
aws ec2 create-subnet \
  --vpc-id vpc-00f23a771924c6de0 \
  --cidr-block 10.0.0.0/28 \
  --availability-zone ca-central-1d
```

2) Create an Internet Gateway and record the returned InternetGatewayId:
```
aws ec2 create-internet-gateway
```

3) Attach the Internet Gateway to your VPC:
```
aws ec2 attach-internet-gateway \
  --internet-gateway-id igw-0123abcd4567efgh8 \
  --vpc-id vpc-00f23a771924c6de0
```

#### STEP 4: Create a Route Table, Add Internet Route, and Associate the Subnet

1) Create a custom route table in the VPC and record the returned RouteTableId:
```
aws ec2 create-route-table \
  --vpc-id vpc-00f23a771924c6de0
```

2) Add a route directing 0.0.0.0/0 internet traffic to your Internet Gateway:
```
aws ec2 create-route \
  --route-table-id rtb-072b1ac635f296181 \
  --destination-cidr-block 0.0.0.0/0 \
  --gateway-id igw-0958385189cad46c1
```

3) Associate the route table with your target subnet:
```
aws ec2 associate-route-table \
  --subnet-id subnet-055b53af5b126860e \
  --route-table-id rtb-072b1ac635f296181
```

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/i4-pdCZHoBw
