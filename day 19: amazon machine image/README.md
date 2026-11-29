# The Amazon Machine Image (AMI)

## INTRODUCTION
An Amazon Machine Image (AMI) is a reusable template, similar to a "golden master copy" or snapshot that packages the software configuration required to launch an Amazon EC2 instance. 
For example, a team can configure a single EC2 instance with Ubuntu 22.04, Nginx, Flask, and application settings, save it as an AMI, and launch identical servers repeatedly without rebuilding from scratch.

## KEY ASPECTS OF AMIs COVERED IN THIS MODULE INCLUDE:
CORE COMPONENTS:

Root Volume Template: The base OS (such as Ubuntu, Amazon Linux, or Windows Server) and optional pre-installed software (such as Apache, MySQL, or Python).

Launch Permissions: Controls specifying which accounts can launch instances from the AMI.

Block Device Mapping: Defines the root and additional EBS storage volumes attached at launch.

AMI CATEGORIES:

AWS-Provided AMIs: Official images maintained by AWS (e.g., Amazon Linux, Windows Server, Red Hat).

Marketplace AMIs: Pre-built vendor images (e.g., WordPress, Jenkins, Deep Learning AMIs).

Community AMIs: Publicly shared images from other AWS users (e.g., open-source or custom Linux builds).

Custom AMIs: Images built from your own configured instances (e.g., a custom Flask web server or database template).

Key Benefits: Delivers deployment consistency, faster launches with pre-installed software, automation for Auto Scaling and CI/CD pipelines, disaster recovery support, and control over OS patches and software packages.

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/l2TzIPLieo4
