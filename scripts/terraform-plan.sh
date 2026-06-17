#!/bin/bash

ENVIRONMENT=$1

if [ -z "$ENVIRONMENT" ]; then
  echo "Usage: $0 <environment> (dev|test|prod)"
  exit 1
fi

cd environments/$ENVIRONMENT || exit 1

terraform plan -var-file="terraform.tfvars"
echo "Terraform plan completed for $ENVIRONMENT environment"