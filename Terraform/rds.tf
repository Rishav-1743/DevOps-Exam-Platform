# -----------------------------
# PostgreSQL Security Group
# -----------------------------

resource "aws_security_group" "postgres" {

  name = "${var.project_name}-${var.environment}-postgres-sg"

  description = "PostgreSQL access from EKS nodes"

  vpc_id = aws_vpc.main.id


  tags = {

    Name = "${var.project_name}-${var.environment}-postgres-sg"

  }
}


# -----------------------------
# PostgreSQL Ingress Rule
# -----------------------------

resource "aws_vpc_security_group_ingress_rule" "postgres_from_eks" {

  security_group_id = aws_security_group.postgres.id


  referenced_security_group_id = (
    aws_eks_cluster.main.vpc_config[0].cluster_security_group_id
  )


  from_port = 5432

  to_port = 5432


  ip_protocol = "tcp"


  description = "PostgreSQL access from EKS cluster"

}



# -----------------------------
# RDS Subnet Group
# -----------------------------

resource "aws_db_subnet_group" "postgres" {


  name = "${var.project_name}-${var.environment}-postgres-subnet-group"


  subnet_ids = aws_subnet.private[*].id



  tags = {


    Name = "${var.project_name}-${var.environment}-postgres-subnet-group"


  }

}



# -----------------------------
# RDS PostgreSQL Instance
# -----------------------------

resource "aws_db_instance" "postgres" {


  identifier = "${var.project_name}-${var.environment}-postgres"



  engine = "postgres"



  instance_class = var.db_instance_class



  allocated_storage = var.db_allocated_storage



  max_allocated_storage = 100



  storage_type = "gp3"



  storage_encrypted = true



  db_name = var.db_name



  username = var.db_username



  # AWS automatically stores credentials in Secrets Manager
  manage_master_user_password = true



  port = 5432



  db_subnet_group_name = aws_db_subnet_group.postgres.name



  vpc_security_group_ids = [

    aws_security_group.postgres.id

  ]



  publicly_accessible = false



  multi_az = false



  backup_retention_period = 7



  auto_minor_version_upgrade = true



  deletion_protection = false



  skip_final_snapshot = true



  tags = {


    Name = "${var.project_name}-${var.environment}-postgres"


  }

}
