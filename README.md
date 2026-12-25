# Nextops Terraform

Terraform configurations are in `envirnoment/dev`, `envirnoment/qa`, and
`envirnoment/prod`. Reusable Azure resources are in `modules/`.

## Dev

The dev resource group is named `doll`. State is stored locally because the
previous remote-state resource group and storage account do not exist in the
Azure subscription. Before running Terraform, sign in and select the target
subscription:

```powershell
az login
az account set --subscription "<SUBSCRIPTION_ID>"
terraform -chdir=envirnoment/dev init -reconfigure
terraform -chdir=envirnoment/dev validate
terraform -chdir=envirnoment/dev plan
```

Terraform prompts for the sensitive `admin_password` variable when planning.
This is the Linux VM administrator password, not the Azure Portal password.
Review the plan before applying it.

## QA and Prod

QA and prod currently create only their environment-specific resource group.
Other resource maps are empty so these starter plans do not create VMs or
network resources. Before running Terraform, sign in and select the target
subscription as shown above:

```powershell
terraform -chdir=envirnoment/qa init -reconfigure
terraform -chdir=envirnoment/qa validate
terraform -chdir=envirnoment/qa plan

terraform -chdir=envirnoment/prod init -reconfigure
terraform -chdir=envirnoment/prod validate
terraform -chdir=envirnoment/prod plan
```

Review each plan before applying it.

## Azure DevOps pipeline

`azure-pipelines.yml` runs the six modular stage templates in
`pipelines/templates/`. This repository's actual environment folder is
`envirnoment/` (not `environments/`); each pipeline run selects one
environment. Pull requests and feature branches stop after planning. On
`main`, approval and apply are gated as configured by the runtime parameters.

The current Terraform configurations do not declare a remote backend. The
Infracost, plan, and apply stages deliberately fail until an AzureRM remote
backend is configured in each environment; local state cannot safely be shared
between ephemeral pipeline workspaces. Configure the backend before enabling
plan/apply for real deployments, using a distinct state key per environment.

### Pipeline prerequisites

- Create the self-hosted Windows agent pool `Next-Door-Pool` and install
  `terraform.exe`, `tfsec.exe`, `trivy.exe`, `checkov.exe`, `gitleaks.exe`, and
  `infracost.exe` under `C:\Tools`, or pass a different `toolsPath` parameter.
- Create the Azure service connection `Next-Door-Svc` with either service
  principal secret authentication or workload identity federation, and grant
  it least-privilege access to the target subscription and remote state.
- Create Azure DevOps Environments named `dev`, `qa`, and `prod`. Configure any
  additional environment checks/approvals there; the YAML approval stage is
  restricted to `refs/heads/main`.
- Create the `terraform-secrets` variable group, authorize this pipeline to
  use it, and add `INFRACOST_API_KEY` and `TF_VAR_admin_password` as secret
  variables. The latter is required for dev's Linux VMs. Do not put secrets in
  the checked-in environment `terraform.tfvars` files.
- Supply approver email addresses through the `approvers` runtime parameter.
  Set `approvalTimeoutMinutes` as needed; the default is 1440 minutes and a
  timeout rejects the approval.
- Restrict pipeline artifact retention for `tfplan-*` artifacts. Saved plan
  binaries may contain sensitive values; keep access and retention limited.

The pipeline defaults all stage and scanner toggles to enabled. Security scans
fail the build by default; Infracost is soft-fail by default when its token is
missing. Use `runManualApproval: false` only when intentionally allowing a
main-branch apply without this approval stage.

## CI pipeline

The GitHub Actions workflow in `.github/workflows/terraform.yml` checks
formatting and validates dev, QA, and prod on pushes and pull requests. It does
not run plans or apply infrastructure changes. State is currently local, so a
GitHub-hosted runner cannot safely plan against the same state as a local
checkout. Configure shared remote state and Azure authentication before adding
automated plan or apply steps.
