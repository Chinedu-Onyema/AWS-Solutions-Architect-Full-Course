# Denial of Service and Distributed Denial of Service Attacks with AWS Shield

# INTRODUCTION

A Denial of Service (DoS) attack is a deliberate attempt to overwhelm a website or application, whether on-premises or in the cloud, with excessive traffic from a single source so legitimate users cannot access it. 
A Distributed Denial of Service (DDoS) attack scales this disruption across multiple sources, such as coordinated attackers or a network of compromised machines ("bots"), making it far harder to block at the source and capable of causing severe operational and financial impact.

AWS Shield helps mitigate DDoS threats across two tiers while operating alongside the AWS Shared Responsibility Model (where running on AWS does not automatically secure your application layer):

AWS Shield Standard: Included automatically at no extra cost for all AWS customers. 
Uses real-time traffic analysis to detect and automatically mitigate common, frequent DDoS attacks.

AWS Shield Advanced: Paid tier offering deeper attack diagnostics and detection/mitigation for more sophisticated DDoS attacks.
Integrates with Amazon CloudFront, Amazon Route 53, and Elastic Load Balancing, and pairs with AWS WAF custom rules for complex mitigation.

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/Grg2r3PR6wc
