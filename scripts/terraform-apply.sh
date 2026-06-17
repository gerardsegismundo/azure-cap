#!/bin/bash

ENVIRONMENT=$1

if [ -z "$ENVIRONMENT" ]; then
  echo "Usage: $0 <environment> (dev|test|prod)"
  exit 1
fi

cd environments/$ENVIRONMENT || exit 1

terraform apply -var-file="terraform.tfvars" -auto-approve
echo "Terraform apply completed for $ENVIRONMENT environment"