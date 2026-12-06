# Object Storage, Amazon S3, and Key Features of Amazon S3

## INTRODUCTION
Object storage stores files as standalone objects paired with metadata and a unique identifier, offering virtually unlimited scalability compared to hierarchical file storage or block storage (where modifying a file updates only changed chunks rather than replacing the full object). 
Amazon Simple Storage Service (Amazon S3) is AWS's primary object storage service, accessible globally via buckets and objects up to 5 TB, supporting media, backups, documents, logs, and static websites under a 6-month Free Tier for new AWS accounts.

## KEY CONCEPTS AND AMAZON S3 CAPABILITIES COVERED IN THIS MODULE INCLUDE:

### Core Storage Structure & Data Types

Stores objects (data, metadata, and key/unique ID) inside uniquely named buckets

Supports images, videos, documents, backups, static website files (HTML, CSS, JS), and log/analytics files

### Access, Data Protection & Governance

Access Control & Permissions: Governs access through IAM policies, bucket policies, and ACLs

Versioning & Object Lock: Preserves object history across edits/deletions and prevents deletion or overwrite for compliance retention periods

Encryption & Object Tagging: Protects data at rest/in transit (via S3 or KMS keys) and applies metadata tags (such as Project=Alpha or Department=Finance) for organization, tracking, or billing

### Cost Optimization, Automation & Resilience

Storage Classes, Lifecycle Policies & Intelligent-Tiering: Matches cost and access frequency across tiers (such as Standard, Infrequent Access, and Glacier), automates transitions/expiration, and shifts infrequently accessed objects automatically

Static Website Hosting, Event Notifications & Replication: Serves static sites directly from S3, triggers workflows (such as AWS Lambda) on object events, and replicates data across AWS Regions

Durability & Pay-As-You-Go Billing: Delivers 99.999999999% (11 nines) durability with CloudTrail/CloudWatch monitoring and usage-based pricing for storage and requests

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/P4tp78bM3dQ


