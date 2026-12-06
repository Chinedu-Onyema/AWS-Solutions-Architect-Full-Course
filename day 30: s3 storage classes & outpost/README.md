# Amazon S3 Storage Classes, AWS Outposts, and Amazon S3 Outposts

## INTRODUCTION

Amazon S3 storage classes let you match object storage costs, durability, and retrieval speed to how frequently and urgently your data is accessed under a pay-as-you-use pricing model. Alongside cloud-hosted S3 tiers, AWS Outposts and Amazon S3 Outposts bring AWS infrastructure and S3 buckets physically into on-premises facilities or data centers for low latency, local processing, and data residency requirements.

## KEY STORAGE TIERS AND HYBRID CAPABILITIES COVERED IN THIS MODULE INCLUDE:

| STORAGE CLASS / SERVICE | PRIMARY USE CASE | ACCESS / RETRIEVAL PROFILE | COST & RESILIENCE NOTES
| -------- | -------- | -------- | -------- |
| S3 Standard | Frequently accessed data (websites, apps, media, daily files) | Instant access (ms), 24/7 availability | Higher storage cost; multi-AZ durability within the Region |
| S3 Standard-IA | Occasionally accessed data needing fast access (backups, older files) | Instant access (ms) | Lower storage cost than Standard plus retrieval fee; multi-AZ durability |
| S3 One Zone-IA | Infrequently accessed data that can be recreated if lost (temp reports, cached logs) | Instant access (ms) | Cheapest IA option; stored in a single Availability Zone (riskier during zone outage) |
| S3 Intelligent-Tiering | Data with changing or unpredictable access patterns | Instant access (ms) for frequent/IA tiers; longer for archive tiers | Automatically shifts objects across tiers; incurs storage plus a small monitoring fee |
| S3 Glacier Instant Retrieval | Rarely accessed data requiring immediate retrieval (medical records, design files) | Instant access (ms) | Lower cost than Standard/Standard-IA with retrieval fee; multi-AZ durability |
| S3 Glacier Flexible Retrieval | Long-term archives with flexible retrieval windows (compliance, historical data) | Minutes to hours (Expedited, Standard, or Bulk: 5–12 hrs) | Very low storage cost; retrieval speed affects cost; multi-AZ durability |
| S3 Glacier Deep Archive | Long-term retention and compliance archives almost never accessed (7–10+ years) | 12–48 hours | Lowest-cost S3 storage class; multi-AZ durability |
| AWS Outposts & S3 Outposts | On-premises AWS racks and local S3 buckets using the same S3 APIs/tools | Local on-site execution with cloud connectivity | Built for low latency, regulatory/data residency rules, and local data processing |

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/Kyiuncj7c9Y
