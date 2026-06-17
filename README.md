# Azure Terraform Infrastructure

Infrastructure as Code for Azure resources using Terraform with multi-environment support.

## Structure

```
terraform-infra/
├── .azure-pipelines/     # Azure DevOps pipeline configuration
├── modules/              # Reusable Terraform modules
│   ├── resource-group/   # Resource group module
│   ├── vnet/             # Virtual network module
│   └── storage-account/  # Storage account module
├── environments/         # Environment-specific configurations
│   ├── dev/              # Development environment
│   ├── test/             # Test environment
│   └── prod/             # Production environment
├── scripts/              # Helper scripts for Terraform operations
├── versions.tf           # Provider requirements
└── README.md
```

## Usage

### Initialize
```bash
../scripts/terraform-init.sh <environment>
```

### Plan
```bash
../scripts/terraform-plan.sh <environment>
```

### Apply
```bash
../scripts/terraform-apply.sh <environment>
```

## Environments

- **dev**: Development environment with isolated resources
- **test**: Testing environment for validation
- **prod**: Production environment

Each environment has its own backend state and variable configurations.