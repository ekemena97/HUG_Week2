variable "region" {
  type    = string
  default = "us-east-1"
}

variable "name" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "asg_min" {
  type    = number
  default = 1
}

variable "asg_max" {
  type    = number
  default = 3
}

variable "asg_desired" {
  type    = number
  default = 1
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "target_cpu_utilization" {
  type    = number
  default = 40
}

variable "db_username" {
  type    = string
  default = "appuser"
}

variable "db_password" {
  type    = string
  default = "ChangeMeStrong123!"
}

variable "db_name" {
  type    = string
  default = "appdb"
}

variable "db_multi_az" {
  type    = bool
  default = false
}

variable "alert_email" {
  type = string
}
