#!/bin/bash

# Variables
APP1="vote_app"
APP2="result_app"

REGION1="us-east-1"
REGION2="us-west-2"

# Create key for APP1 in us-east-1
aws ec2 create-key-pair \
  --key-name "${APP1}_key" \
  --region "$REGION1" \
  --query 'KeyMaterial' \
  --output text > "${APP1}_key.pem"

# Create key for APP2 in us-west-2
aws ec2 create-key-pair \
  --key-name "${APP2}_key" \
  --region "$REGION2" \
  --query 'KeyMaterial' \
  --output text > "${APP2}_key.pem"

# Set permissions
chmod 400 "${APP1}_key.pem"
chmod 400 "${APP2}_key.pem"

echo "Keys created successfully in $REGION1 and $REGION2."
