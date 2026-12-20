aws_region = "ap-south-1"

project_name = "exam-platform"

environment = "dev"

vpc_cidr = "10.0.0.0/16"

cluster_name = "exam-platform-eks"

kubernetes_version = "1.34"

node_instance_type = "t3.medium"

desired_nodes = 2

min_nodes = 2

max_nodes = 4

db_name = "examdb"

db_username = "postgresadmin"

db_password = "YourStrongPassword@123"

db_instance_class = "db.t3.micro"

db_allocated_storage = 20

eks_public_access_cidrs = [
  "0.0.0.0/0"
]
