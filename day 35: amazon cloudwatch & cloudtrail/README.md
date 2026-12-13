# Amazon CloudWatch and Amazon CloudTrail

## INTRODUCTION

Amazon CloudWatch provides monitoring and observability across AWS resources and applications by collecting operational metrics, storing/searching logs, evaluating threshold alarms, and visualizing dashboards. 
Amazon CloudTrail records account activity and API calls across the AWS Management Console, AWS CLI, and SDKs to support security auditing, compliance, and operational troubleshooting. 
Both services include 6-month Free Tier allowances for new AWS accounts, CloudWatch provides 10 custom metrics, 10 alarms, 5 GB of log ingestion, and 5 GB of log storage per month, while CloudTrail includes one multi-region management event trail delivering events to an S3 bucket.

## KEY MONITORING, AUDITING, AND EVENT-DRIVEN CAPABILITIES COVERED IN THIS MODULE INCLUDE:

1) CloudWatch Metrics, Alarms, and Events (EventBridge)

   Metrics: Numeric performance data points (such as EC2 CPUUtilization, NetworkIn, and DiskReadOps; S3 NumberOfObjects and BucketSizeBytes; and RDS DatabaseConnections and FreeStorageSpace) collected at 5-minute intervals by default, 1-minute intervals with Detailed Monitoring, or as custom metrics.

   Alarms: Threshold watchers in OK, ALARM, or INSUFFICIENT_DATA states that can send SNS notifications (email, SMS, Lambda), trigger EC2 auto-scaling, or stop, terminate, reboot, or recover EC2 instances.

   Events (Amazon EventBridge): Real-time notifications of AWS state changes (such as EC2 state transitions, RDS snapshots, or S3 uploads) paired with rules to automate responses like invoking Lambda alerts or logging IAM user creation to S3.

2) Amazon CloudTrail Auditing & Activity Tracking
  
   Tracks who performed actions, what API calls or resource changes occurred, and when they happened across Console, CLI, and SDK activity.

   Supports security investigations, compliance audits, and root-cause troubleshooting when infrastructure or applications fail.

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/V8EvvZfIP0Y
