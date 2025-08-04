<!-- Use this file to provide workspace-specific custom instructions to Copilot. For more details, visit https://code.visualstudio.com/docs/copilot/copilot-customization#_use-a-githubcopilotinstructionsmd-file -->

# DevOps Project Instructions

This is a comprehensive DevOps project with infrastructure as code, configuration management, and automation tools.

## Project Context
- Use Terraform for infrastructure provisioning
- Use Ansible for configuration management
- Follow HashiCorp Configuration Language (HCL) best practices for Terraform
- Follow YAML best practices for Ansible playbooks and Kubernetes manifests
- Use semantic versioning for releases
- Follow GitOps principles for deployments

## Code Style Guidelines
- Use consistent indentation (2 spaces for YAML, 2 spaces for Terraform)
- Add meaningful comments to complex configurations
- Use descriptive variable names
- Group related resources together
- Use modules for reusable components

## Security Considerations
- Never hardcode secrets or credentials
- Use environment variables or secret management systems
- Follow principle of least privilege
- Enable encryption for data at rest and in transit
- Regularly update dependencies and base images

## Testing
- Test Terraform configurations with `terraform plan`
- Validate Ansible playbooks with `ansible-lint`
- Test Docker images for vulnerabilities
- Validate Kubernetes manifests before applying
