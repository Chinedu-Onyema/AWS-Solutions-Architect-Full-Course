# Creating an IAM User with the AWS CLI

## INTRODUCTION
Creating IAM users via the AWS Command Line Interface (AWS CLI) lets administrators automate user onboarding, configure console sign-in URLs through an account alias, generate programmatic access keys, and enforce password self-management without manual console clicks.

## THIS WORKFLOW COVERS FOUR MAIN STEPS:

1) Account Alias Setup: Checking existing account aliases and creating a custom alias so IAM users get a friendly sign-in URL (https://<your-account-alias>[.signin.aws.amazon.com/console](https://.signin.aws.amazon.com/console)).

2) IAM User & Login Profile Creation: Defining shell variables, creating the IAM user, and configuring a console login profile that requires a password reset on first sign-in.

3) Programmatic Access Keys: Generating an AWS access key pair for CLI/SDK usage.

4) Password Change Permissions: Attaching the IAMUserChangePassword managed policy so the user can update their password.

## STEP-BY-STEP AWS CLI DEPLOYMENT GUIDE

Step 1: Check and Create an AWS Account Alias

1) Check if your account already has an alias configured:
   <PRE>aws iam list-account-aliases</PRE>

2) Create a unique account alias (replace iam-users-url-link-access with your preferred alias):
   <PRE>aws iam create-account-alias --account-alias iam-users-url-link-access</PRE>

   Your customized IAM sign-in URL will follow this pattern:
```text
https://iam-users-url-link-access.signin.aws.amazon.com/console
```

Step 2: Create the IAM User and Console Login Profile

1) Export variables for the new IAM user and an initial temporary password that satisfies your AWS account password policy:
```
USER_NAME="MrC"
TEMP_PASSWORD="TemporaryPass123!"
echo "$USER_NAME $TEMP_PASSWORD"
```

2) Create the IAM user:
```
aws iam create-user --user-name "$USER_NAME"
echo "Created IAM user: $USER_NAME"
```

3) Create the console login profile with --password-reset-required so the user must change the temporary password upon signing in:
```
aws iam create-login-profile \
  --user-name "$USER_NAME" \
  --password "$TEMP_PASSWORD" \
  --password-reset-required
```

Step 3: Generate Programmatic Access Keys and Attach Password Policy

1) Create an access key pair so the user can authenticate via the AWS CLI or SDKs (record the output securely at creation time):
```
aws iam create-access-key --user-name "$USER_NAME"
echo "Copy your Access keys for IAM user '$USER_NAME' created with console and programmatic access."
```

2) Attach the IAMUserChangePassword AWS managed policy so the user is permitted to update their password:
```
aws iam attach-user-policy \
  --user-name "$USER_NAME" \
  --policy-arn arn:aws:iam::aws:policy/IAMUserChangePassword
```

3) Share the console sign-in URL ([https://iam-users-url-link-access.signin.aws.amazon.com/console](https://iam-users-url-link-access.signin.aws.amazon.com/console)), username, and temporary password with the user.

### WATCH VIDEO WALKTHROUGH HERE: https://youtu.be/O_43ZVX3Ie8
   
