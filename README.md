# Terraform Web Platform (Multi-Environment, Auto-Scaling)

Production-ready AWS web application infrastructure with separate **dev** and **prod** environments. 
Core: VPC, ALB, Auto Scaling Group (EC2), RDS MySQL, CloudWatch alarms + SNS.
Everything is modularized for reuse.

## Structure
```
terraform-web-platform/
├── environments/
│   ├── dev/
│   └── prod/
├── modules/
│   ├── networking/
│   ├── compute/
│   ├── database/
│   └── monitoring/
└── README.md
```
> State is local by default (for beginners). Switch to an S3 remote backend later.

## Quickstart
1. Install Terraform and configure AWS credentials (`aws configure`).
2. Edit `environments/dev/terraform.tfvars` (or prod) — set your email for alerts and VPC CIDRs if needed.
3. Deploy:
```
cd environments/dev
terraform init
terraform apply -auto-approve
```
4. Output `alb_dns_name` gives a URL. Open it to see the sample app (Nginx).
5. To scale test, generate load on `/` or tweak the CPU threshold in `modules/monitoring`.

## Notes
- EC2 instances are in **private subnets** (no public IPs). Outbound via a NAT gateway.
- ALB is public. Security groups allow 80/443 to ALB; ALB -> instances on 80; app -> DB on 3306.
- RDS is in private subnets (Multi-AZ toggle via `multi_az` var).
- CloudWatch alarms on ASG average CPU send to SNS (email subscription requires confirmation).
- Variables are documented in each module's `variables.tf`. Outputs are in `outputs.tf` per env.
