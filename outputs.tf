# -----------------------------
# EKS Outputs
# -----------------------------

output "eks_cluster_name" {

  description = "EKS cluster name"

  value = aws_eks_cluster.main.name

}


output "eks_cluster_endpoint" {

  description = "EKS API endpoint"

  value = aws_eks_cluster.main.endpoint

}


output "eks_cluster_arn" {

  description = "EKS cluster ARN"

  value = aws_eks_cluster.main.arn

}



# -----------------------------
# VPC Outputs
# -----------------------------

output "vpc_id" {

  description = "VPC ID"

  value = aws_vpc.main.id

}


output "private_subnets" {

  description = "Private subnet IDs"

  value = aws_subnet.private[*].id

}



# -----------------------------
# RDS Outputs
# -----------------------------

output "postgres_endpoint" {

  description = "PostgreSQL endpoint"

  value = aws_db_instance.postgres.endpoint

}


output "postgres_database_name" {

  description = "Database name"

  value = aws_db_instance.postgres.db_name

}


output "postgres_secret_arn" {

  description = "AWS Secrets Manager ARN containing RDS password"

  value = aws_db_instance.postgres.master_user_secret[0].secret_arn

}
