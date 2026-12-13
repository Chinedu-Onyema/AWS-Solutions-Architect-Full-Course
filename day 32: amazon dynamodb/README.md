# Amazon DynamoDB and DynamoDB Accelerator (DAX)

## INTRODUCTION

Amazon DynamoDB is a fully managed, serverless NoSQL database service that stores key-value and document data with consistent millisecond performance and automatic scaling without requiring server management. For new AWS accounts, it includes a 6-month Free Tier allowance of 25 GB of storage, 25 write capacity units (WCUs), and 25 read capacity units (RCUs) per month.

## KEY CONCEPTS AND CAPABILITIES COVERED IN THIS MODULE INCLUDE:

1) Core Characteristics of Amazon DynamoDB.

   Scalability: Scales seamlessly from small workloads to millions of users without manual intervention

   High Performance: Delivers fast response times even as datasets grow large

   No Server Management: Serverless architecture where AWS manages underlying servers, scaling, backups, and availability

   Flexible Data Model: Uses key-value pairs or documents rather than rigid relational rows and columns

2) Common Use Cases.

   Gaming: Player profiles, scores, and progression state

   E-Commerce: Shopping carts, product catalogs, and orders

   IoT Devices: High-frequency sensor telemetry updates

   Social Media Applications: Likes, comments, and direct messages

3) Amazon DynamoDB Accelerator (DAX).

   An in-memory read cache that accelerates repeated DynamoDB reads from milliseconds to microseconds

   Offloads read traffic from DynamoDB for read-heavy workloads (such as leaderboards, feeds, and shopping carts), while writes continue to target DynamoDB directly

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/aI6F_372wAY
