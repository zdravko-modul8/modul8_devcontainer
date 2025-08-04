#!/bin/bash

# DevOps Environment Setup Script
set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if required tools are installed
check_dependencies() {
    print_status "Checking dependencies..."
    
    local missing_tools=()
    
    if ! command -v terraform &> /dev/null; then
        missing_tools+=("terraform")
    fi
    
    if ! command -v ansible &> /dev/null; then
        missing_tools+=("ansible")
    fi
    
    if ! command -v docker &> /dev/null; then
        missing_tools+=("docker")
    fi
    
    if ! command -v kubectl &> /dev/null; then
        missing_tools+=("kubectl")
    fi
    
    if [ ${#missing_tools[@]} -ne 0 ]; then
        print_error "Missing required tools: ${missing_tools[*]}"
        print_status "Please install missing tools or use the devcontainer"
        exit 1
    fi
    
    print_status "All dependencies found!"
}

# Initialize Terraform
init_terraform() {
    print_status "Initializing Terraform..."
    cd terraform
    terraform init
    terraform validate
    print_status "Terraform initialized successfully!"
    cd ..
}

# Validate Ansible playbooks
validate_ansible() {
    print_status "Validating Ansible playbooks..."
    cd ansible
    ansible-lint playbooks/setup.yml || print_warning "Ansible lint warnings found"
    ansible-playbook --syntax-check playbooks/setup.yml
    print_status "Ansible playbooks validated!"
    cd ..
}

# Validate Kubernetes manifests
validate_kubernetes() {
    print_status "Validating Kubernetes manifests..."
    cd kubernetes/manifests
    for file in *.yaml; do
        kubectl apply --dry-run=client -f "$file"
    done
    print_status "Kubernetes manifests validated!"
    cd ../..
}

# Build and test Docker images
test_docker() {
    print_status "Testing Docker configuration..."
    cd docker
    docker-compose config
    print_status "Docker Compose configuration validated!"
    cd ..
}

# Main execution
main() {
    print_status "Starting DevOps environment setup..."
    
    check_dependencies
    init_terraform
    validate_ansible
    validate_kubernetes
    test_docker
    
    print_status "Environment setup completed successfully! 🚀"
    print_status "You can now:"
    print_status "  - Deploy infrastructure: cd terraform && terraform apply"
    print_status "  - Configure servers: cd ansible && ansible-playbook -i inventory/dev playbooks/setup.yml"
    print_status "  - Deploy to Kubernetes: kubectl apply -f kubernetes/manifests/"
    print_status "  - Start local development: cd docker && docker-compose up"
}

# Run main function
main "$@"
