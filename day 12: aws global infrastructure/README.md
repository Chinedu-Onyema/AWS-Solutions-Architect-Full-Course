# AWS Global Infrastructure, Regions, and Availability Zones

## INTRODUCTION
AWS Global Infrastructure is the worldwide physical and logical foundation, data centers, servers, networking hardware, Regions, Availability Zones, Local Zones, Outposts, and Edge Locations, that delivers AWS cloud services with high availability, low latency, scalability, security, and global reach across more than 30 Regions.

## CORE INFRASTRUCTURE BUILDING BLOCKS AND REGION CONSIDERATIONS INCLUDE:
1) Infrastructure Components:
   Region: A geographic area containing multiple data centers connected over AWS's high-speed fiber network, where data stays within the Region unless explicitly configured to move and operations align with local regulations.
   Availability Zone (AZ): One or more isolated data centers within a Region separated by tens of miles, close enough for low latency, yet far enough apart that a localized disruption is less likely to impact multiple AZs.
   Edge Location: Caching sites used for faster content delivery.
   Local Zone: Smaller AWS infrastructure hubs placed closer to major population centers.
   Outpost: AWS infrastructure deployed on-premises for hybrid/local requirements.

2) Four Factors for Choosing a Region:
   Compliance & Data Governance: Keeping data inside specific legal or geographic boundaries (such as the UK or Cape Town/Stockholm data residency rules).
   Proximity to Customers: Choosing a Region closer to end users to reduce latency.
   Service Availability: Verifying that required AWS services and features are supported in the chosen Region.
   Pricing: Comparing regional costs, including factors such as local tax structures.

3) Multi-AZ Resilience Best Practice: Running workloads across a single AZ exposes an application to a single zone failure, whereas deploying across at least two Availability Zones (for example, running EC2 instances across separate AZs within a Region) keeps the application available if one AZ experiences an issue.

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/vJXUqTETuXs
