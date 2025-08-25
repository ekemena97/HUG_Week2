terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

resource "aws_db_subnet_group" "this" {
  name       = "${var.name}-db-subnets"
  subnet_ids = var.private_subnet_ids
  tags       = merge(var.tags, { Name = "${var.name}-db-subnets" })
}

resource "aws_db_parameter_group" "this" {
  name   = "${var.name}-mysql-params"
  family = "mysql8.0"
  tags   = merge(var.tags, { Name = "${var.name}-mysql-params" })
}

resource "aws_db_instance" "this" {
  identifier                 = "${var.name}-mysql"
  engine                     = "mysql"
  engine_version             = var.engine_version
  instance_class             = var.instance_class
  allocated_storage          = var.allocated_storage
  db_subnet_group_name       = aws_db_subnet_group.this.name
  vpc_security_group_ids     = [var.sg_db_id]
  username                   = var.username
  password                   = var.password
  db_name                    = var.db_name
  backup_retention_period    = var.backup_retention_days
  skip_final_snapshot        = var.skip_final_snapshot
  multi_az                   = var.multi_az
  deletion_protection        = var.deletion_protection
  apply_immediately          = true
  parameter_group_name       = aws_db_parameter_group.this.name
  publicly_accessible        = false
  storage_encrypted          = true
  auto_minor_version_upgrade = true

  tags = merge(var.tags, { Name = "${var.name}-db" })
}

output "db_endpoint" { value = aws_db_instance.this.address }
