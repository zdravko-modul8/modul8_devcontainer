#!/bin/bash

# Deploy infrastructure using Terraform
set -e

ENVIRONMENT=${1:-dev}
ACTION=${2:-plan}

echo "🚀 Deploying infrastructure for environment: $ENVIRONMENT"

cd terraform

# Initialize if needed
if [ ! -d ".terraform" ]; then
    echo "Initializing Terraform..."
    terraform init
fi

# Select or create workspace
echo "Selecting workspace: $ENVIRONMENT"
terraform workspace select $ENVIRONMENT 2>/dev/null || terraform workspace new $ENVIRONMENT

# Copy environment-specific variables if they exist
if [ -f "environments/$ENVIRONMENT.tfvars" ]; then
    echo "Using environment-specific variables..."
    VAR_FILE="-var-file=environments/$ENVIRONMENT.tfvars"
else
    echo "No environment-specific variables found, using defaults..."
    VAR_FILE=""
fi

# Execute Terraform command
case $ACTION in
    plan)
        echo "Planning infrastructure changes..."
        terraform plan $VAR_FILE
        ;;
    apply)
        echo "Applying infrastructure changes..."
        terraform apply $VAR_FILE -auto-approve
        ;;
    destroy)
        echo "Destroying infrastructure..."
        terraform destroy $VAR_FILE -auto-approve
        ;;
    *)
        echo "Unknown action: $ACTION"
        echo "Usage: $0 [environment] [plan|apply|destroy]"
        exit 1
        ;;
esac

echo "✅ Terraform $ACTION completed for $ENVIRONMENT environment"
