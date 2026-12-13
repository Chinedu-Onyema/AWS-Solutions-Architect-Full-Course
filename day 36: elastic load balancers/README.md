# Elastic Load Balancers (ELB)

## INTRODUCTION
Elastic Load Balancing (ELB) distributes incoming application traffic across multiple targets, such as EC2 instances, to keep applications responsive, isolate unhealthy targets, and prevent any single backend resource from becoming overloaded. New AWS accounts receive a 6-month Free Tier allowance of 750 hours per month.

| LOAD BALANCER TYPE | OSI LAYER / SCOPE | BEST FOR | TRAFFIC & ROUTING CHARACTERISTICS
| -------- | -------- | -------- | -------- |
| Application Load Balancer (ALB) | Layer 7 (HTTP/HTTPS) | Websites, microservices, container apps (ECS/EKS), APIs | Routes requests based on HTTP/HTTPS content such as URL paths (e.g., /login, /image, /videos) across healthy targets |
| Network Load Balancer (NLB) | Layer 4 (TCP/UDP/TLS) | Gaming, financial/stock trading apps, high-throughput low-latency workloads | Handles millions of requests per second with very low latency at the connection/port level |
| Gateway Load Balancer (GLB) | Layer 3 (Network/Subnets) | Security-heavy workloads requiring third-party inspection appliances | Routes traffic through third-party virtual appliances such as firewalls, intrusion detection, or deep packet inspection systems |
| Classic Load Balancer (CLB) | Legacy (Layer 4 & Layer 7) | Existing legacy applications already using CLB (not recommended for new apps) | Supports basic TCP and HTTP/HTTPS distribution across instances without modern routing capabilities |

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/7f_PkL44Nm0
