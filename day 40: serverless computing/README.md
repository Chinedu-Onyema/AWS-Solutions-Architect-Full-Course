# Serverless Computing with AWS Lambda and AWS Fargate

## INTRODUCTION
Serverless computing lets you run code or containers without provisioning, patching, or managing underlying servers, automatically scaling up with demand and scaling down when idle while charging based on usage. In this module, AWS Lambda covers event-driven function execution (under an always-free tier of 1 million requests and ~400,000 GB-seconds per month), while AWS Fargate covers serverless container compute for Amazon ECS and Amazon EKS (under a 6-month Free Tier with 50 GB storage and GB-hours of CPU/memory usage).

## KEY CHARACTERISTICS AND SERVICE CAPABILITIES COVERED IN THIS MODULE INCLUDE:

1) Core Serverless Traits

   Eliminates manual server management and cluster patching while scaling automatically with demand

   Charges by execution/usage rather than idle server capacity, with event-driven triggers

2) AWS Lambda

   Runs code in response to events (such as S3 uploads, API Gateway requests, DynamoDB updates, or CloudWatch alarms) across languages like Python, Node.js, Java, Go, C#, and Ruby

   Uses IAM execution roles for scoped access to AWS resources and is billed per request and millisecond execution duration

3) AWS Fargate
  
   Runs Docker containers on Amazon ECS or pods on Amazon EKS without managing EC2 host instances or cluster nodes

   Provisions isolated compute environments per container and bills for requested CPU and memory duration


   ### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/5-dFR19H4lY
