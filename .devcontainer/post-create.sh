#!/bin/bash

# DevContainer Post-Create Script
echo "🚀 Setting up DevOps development environment..."

# Update package lists
sudo apt-get update

# Install additional tools
sudo apt-get install -y \
    curl \
    wget \
    jq \
    tree \
    vim \
    htop \
    git-extras \
    shellcheck \
    yamllint

# Install Ansible
python3 -m pip install --user ansible ansible-lint

# Install additional Python packages for DevOps
python3 -m pip install --user \
    boto3 \
    pyyaml \
    requests \
    click \
    rich

# Install additional CLI tools
# Install k9s for Kubernetes management
curl -sS https://webi.sh/k9s | sh

# Install Helm diff plugin
helm plugin install https://github.com/databus23/helm-diff

# Install tfenv for Terraform version management
git clone https://github.com/tfutils/tfenv.git ~/.tfenv
echo 'export PATH="$HOME/.tfenv/bin:$PATH"' >> ~/.bashrc

# Install pre-commit
python3 -m pip install --user pre-commit

# Make scripts executable
chmod +x scripts/*.sh 2>/dev/null || true

echo "✅ DevOps environment setup complete!"
echo "🔧 Available tools:"
echo "   - Terraform (tfenv for version management)"
echo "   - Ansible + ansible-lint"
echo "   - Docker + Docker Compose"
echo "   - Kubernetes (kubectl, helm, k9s, minikube)"
echo "   - AWS CLI"
echo "   - Azure CLI"
echo "   - Python 3.11 with DevOps packages"
echo "   - Node.js 18"
echo "   - Git with extras"
echo "   - pre-commit hooks"
