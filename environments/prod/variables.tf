# -----------------------------
# Global / Common Variables
# -----------------------------
variable "region" {
  type        = string
  default     = "us-east-1"
  description = "AWS region to deploy resources into"
}

variable "name" {
  type        = string
  description = "Project or application name (used for naming resources)"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Additional resource tags"
}

# -----------------------------
# Networking
# -----------------------------
variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "CIDR block for the VPC"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
  description = "List of public subnet CIDR blocks"
}

variable "private_subnet_cidrs" {
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
  description = "List of private subnet CIDR blocks"
}

# -----------------------------
# Autoscaling / Compute
# -----------------------------
variable "asg_min" {
  type        = number
  default     = 1
  description = "Minimum number of EC2 instances in the Auto Scaling Group"
}

variable "asg_max" {
  type        = number
  default     = 3
  description = "Maximum number of EC2 instances in the Auto Scaling Group"
}

variable "asg_desired" {
  type        = number
  default     = 1
  description = "Desired number of EC2 instances in the Auto Scaling Group"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "EC2 instance type for application servers"
}

variable "target_cpu_utilization" {
  type        = number
  default     = 40
  description = "Target average CPU utilization percentage for ASG scaling"
}

# -----------------------------
# Database (RDS)
# -----------------------------
variable "db_username" {
  type        = string
  default     = "appuser"
  description = "Database master username"
}

variable "db_password" {
  type        = string
  sensitive   = true
  description = "Database master password (should be provided via tfvars or environment variable)"

  validation {
    condition     = length(var.db_password) >= 12
    error_message = "The DB password must be at least 12 characters long."
  }
}

variable "db_name" {
  type        = string
  default     = "appdb"
  description = "Initial database name"
}

variable "db_multi_az" {
  type        = bool
  default     = false
  description = "Enable Multi-AZ deployment for RDS"
}

# -----------------------------
# Monitoring / Alerts
# -----------------------------
variable "alert_email" {
  type        = string
  description = "Email address for CloudWatch/Alarm notifications"
}
