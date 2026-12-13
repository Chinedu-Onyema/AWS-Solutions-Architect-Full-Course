# Amazon Simple Notification Service (SNS) and Amazon Simple Queue Service (SQS)

## INTRODUCTION
Amazon Simple Notification Service (SNS) is a pub/sub messaging service that broadcasts notifications from one source to multiple subscribers, such as email, SMS, mobile/web apps, or AWS services like AWS Lambda, with an always-free tier of 1 million publishes per month.

Amazon Simple Queue Service (SQS) is a managed message queuing service that buffers messages reliably so downstream workers can process them without data loss or traffic spikes overwhelming consumers, also offering an always-free tier of 1 million requests per month.

## KEY MESSAGING PATTERNS AND COMPONENTS COVERED IN THIS MODULE INCLUDE:

1) Amazon SNS (Publish–Subscribe Model)

   Publisher: Sends the message (such as CloudWatch detecting an EC2 failure)

   Topic: The communication channel where messages are published

   Subscriber: Receives published messages via email, SMS, applications, or AWS services (such as Lambda to trigger automated actions)


2) Amazon SQS (Queue / Producer–Consumer Model)
  
   Producer: Sends messages/requests into the queue (such as image upload events from an e-commerce platform)

   Queue: Temporarily holds messages in order until workers are ready

   Consumer: Polls and processes messages (such as EC2 instances or Lambda functions resizing or storing uploaded images)


   ## WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/WDUS_Lw_GEw

