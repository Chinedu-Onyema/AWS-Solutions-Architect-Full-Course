# Differences Between Amazon RDS and Amazon DynamoDB

## INTRODUCTION

Choosing between Amazon RDS and Amazon DynamoDB depends on whether your workload relies on structured relational tables, complex queries, and strict ACID transactions or on flexible schemas, rapid key-value/document lookups, and automatic serverless scaling. Comparing them side by side helps clarify when to choose each database service for application architecture.

## KEY DIFFERENCES COVERED IN THIS COMPARISON MODULE INCLUDE:

| FEATURE | AMAZON RDS | AMAZON DYNAMODB
| -------- | -------- | -------- |
| Type of Database | Relational (SQL) | NoSQL (Key-Value & Document) |
| Schema | Fixed schema (predefined tables, rows, columns) | Schema-less (flexible items with different attributes) |
| Scaling | Vertical scaling (upgrade instance) and read replicas | Horizontal scaling (automatic partitioning, serverless) |
| Performance | Great for complex queries (joins, aggregations, transactions) | Great for fast lookups |
| Best Use Case | Banking, ERP systems, applications with strong relationships | E-commerce carts, gaming profiles, IoT data, real-time apps |
| Management | AWS manages engine & backups, but you manage schema & queries | Fully managed, serverless (no servers to manage) |
| Cost Model | Pay for instance size (CPU, RAM, storage, replicas) | Pay-per-use (reads, writes, storage, on-demand or provisioned capacity) |
| Examples | School system linking Students, Classes, and Teachers | Shopping cart where each user has different items |
| Query Language | SQL | NoSQL API (GetItem, PutItem, Query, Scan) |
| Consistency | Strong transactional consistency (ACID) | Eventual consistency by default, strong consistency optional |

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/Z5cb2nL5Jwo

