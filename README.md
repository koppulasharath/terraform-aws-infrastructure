# AWS infrastructure with Terraform

A practice project. Terraform creates one EC2 server and its security group on AWS, and removes them again with one command.

**Flow:** Terraform files → plan → apply → EC2 and security group → destroy

## Files

| File | What it does |
|---|---|
| `main.tf` | EC2 instance, security group and the Amazon Linux image lookup |
| `variables.tf` | Values you can change |
| `outputs.tf` | Shows the server's public IP and ID |
| `versions.tf` | Terraform and AWS provider versions |

## How to run

You need Terraform, the AWS CLI and an AWS account. AWS may charge you while the server is running.

1. Sign in with `aws configure`. Never save access keys in this folder or show them in a screenshot.
2. Copy `terraform.tfvars.example` to `terraform.tfvars`, then enter your IP address and key pair name.
3. Run:

```bash
terraform init
terraform plan
terraform apply
```

4. Remove everything when you finish:

```bash
terraform destroy
```

## Security choices

- SSH is open to one IP address only, not to the whole internet
- State files, key files and `terraform.tfvars` are ignored by Git

## Screenshots from my run

My run used an earlier version of these files, so some names are different.

**Terraform apply: the server matches the code**

![terraform apply output](./screenshots/terraform-apply.png)

**EC2 server running**

![EC2 instance in the AWS console](./screenshots/ec2-running-instance.png)

**SSH connection**

![SSH session on Amazon Linux](./screenshots/ssh-connection.png)

**Terraform destroy**

![terraform destroy output](./screenshots/terraform-destroy.png)

## Full report

[Open the project report (PDF)](./Terraform-AWS-Report.pdf)

## What I learned

- The init, plan, apply and destroy steps
- Using variables and outputs
- Controlling server access with a security group

## Next improvements

- Keep the state file in S3
- Split the code into modules
