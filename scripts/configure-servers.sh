#!/bin/bash

# Configure servers using Ansible
set -e

INVENTORY=${1:-dev}
PLAYBOOK=${2:-setup.yml}
LIMIT=${3:-all}

echo "🔧 Configuring servers with Ansible"
echo "Inventory: $INVENTORY"
echo "Playbook: $PLAYBOOK"
echo "Limit: $LIMIT"

cd ansible

# Check if inventory exists
if [ ! -f "inventory/$INVENTORY" ]; then
    echo "❌ Inventory file not found: inventory/$INVENTORY"
    exit 1
fi

# Check if playbook exists
if [ ! -f "playbooks/$PLAYBOOK" ]; then
    echo "❌ Playbook not found: playbooks/$PLAYBOOK"
    exit 1
fi

# Run syntax check
echo "Checking playbook syntax..."
ansible-playbook -i inventory/$INVENTORY playbooks/$PLAYBOOK --syntax-check

# Run in check mode first
echo "Running in check mode..."
ansible-playbook -i inventory/$INVENTORY playbooks/$PLAYBOOK --limit=$LIMIT --check

# Ask for confirmation
read -p "Do you want to apply these changes? (y/N) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Applying configuration..."
    ansible-playbook -i inventory/$INVENTORY playbooks/$PLAYBOOK --limit=$LIMIT
    echo "✅ Configuration applied successfully"
else
    echo "ℹ️ Configuration not applied"
fi
