# IAM Identity Center User Creation and Permission Assignment

## INTRODUCTION
AWS IAM Identity Center enables administrators to create and manage user identities centrally, enforce Multi-Factor Authentication (MFA), define custom permission sets, and assign access to AWS accounts through the AWS Management Console. 
Rather than relying on long-lived root credentials for daily operations, teams can provision scoped permission sets, such as read-only EC2 visibility combined with start, stop, and reboot controls, and assign them to users for target AWS accounts.

## THIS WALKTHROUGH COVERS THREE MAIN WORKFLOWS IN THE AWS MANAGEMENT CONSOLE:

User Provisioning & Onboarding: Creating a user in IAM Identity Center, sharing the access portal URL and one-time credentials, enrolling MFA via an authenticator app, and setting a permanent password.

Custom Permission Set Authoring: Defining a custom permission set with a JSON inline policy that scopes allowed EC2 actions (ec2:Describe*, ec2:StartInstances, ec2:StopInstances, ec2:RebootInstances).

Account Assignment & Verification: Assigning the user and permission set to a target AWS account and confirming that the user can sign in and access only the permitted EC2 operations.

## STEP-BY-STEP CONSOLE WALKTHROUGH

Step 1: Create a User in AWS IAM Identity Center:
1) Sign in to the AWS Management Console, search for Identity Center, and open IAM Identity Center (enable it if prompted).
2) In the left navigation pane, select Users and click Add user.
3) Enter the user's identity details (be sure to complete the user type and title fields as well, even when optional fields are checked by AWS).
4) Complete user creation and copy the generated AWS access portal URL, Username, and One-time password to share securely with the user.
5) Have the user open the portal URL, scan the QR code with an authenticator app to enroll MFA, set a new password, and sign in to verify portal access.

Step 2: Create a Custom Permission Set
1) Open IAM Identity Center in the AWS Management Console and select Permission sets under Multi-account permissions.
2) Click Create permission set, choose Custom permission set, and click Next.
3) Under policy configuration, select Inline policy and enter a valid JSON policy scoping EC2 actions (such as read/describe access plus starting, stopping, and rebooting instances):
4) Click Next, provide the permission set details, review the summary on Review and create, and click Create.

Step 3: Assign the Permission Set to an AWS Account and Verify Access
1) In IAM Identity Center, select AWS accounts under Multi-account permissions.
2) Select the target AWS account checkbox and click Assign users or groups.
3) Under Users, select the checkbox for the target user and click Next.
4) Select the checkbox for your custom Permission set and click Next.
5) On Review and submit, click Submit to apply the assignment.
6) Have the user sign in with their credentials and verify that they can access the assigned AWS account and perform only the permitted EC2 actions (Describe*, StartInstances, StopInstances, RebootInstances).

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/I3FzJB0U-I4



