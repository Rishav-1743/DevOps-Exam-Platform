# -----------------------------
# EKS Cluster
# -----------------------------

resource "aws_eks_cluster" "main" {

  name = var.cluster_name

  role_arn = aws_iam_role.eks_cluster.arn

  version = var.kubernetes_version


  access_config {

    authentication_mode = "API_AND_CONFIG_MAP"

    bootstrap_cluster_creator_admin_permissions = true

  }


  vpc_config {

    subnet_ids = aws_subnet.private[*].id

    endpoint_private_access = true

    endpoint_public_access = true

    public_access_cidrs = var.eks_public_access_cidrs

  }


  enabled_cluster_log_types = [

    "api",
    "audit",
    "authenticator"

  ]


  tags = {

    Name = var.cluster_name

  }


  depends_on = [

    aws_iam_role_policy_attachment.eks_cluster

  ]

}



# -----------------------------
# EKS Managed Node Group
# -----------------------------

resource "aws_eks_node_group" "main" {


  cluster_name = aws_eks_cluster.main.name


  node_group_name = "${var.project_name}-${var.environment}-nodes"


  node_role_arn = aws_iam_role.eks_nodes.arn


  subnet_ids = aws_subnet.private[*].id



  instance_types = [

    var.node_instance_type

  ]



  ami_type = "AL2023_x86_64_STANDARD"


  capacity_type = "ON_DEMAND"



  scaling_config {


    desired_size = var.desired_nodes


    min_size = var.min_nodes


    max_size = var.max_nodes

  }



  update_config {


    max_unavailable = 1

  }



  tags = {


    Name = "${var.project_name}-${var.environment}-worker"

  }



  depends_on = [

    aws_iam_role_policy_attachment.worker_node,

    aws_iam_role_policy_attachment.ecr_readonly,

    aws_iam_role_policy_attachment.cni,

    aws_route_table_association.private

  ]

}



# -----------------------------
# VPC CNI Add-on
# -----------------------------

resource "aws_eks_addon" "vpc_cni" {


  cluster_name = aws_eks_cluster.main.name


  addon_name = "vpc-cni"



  resolve_conflicts_on_create = "OVERWRITE"


  resolve_conflicts_on_update = "PRESERVE"



  depends_on = [

    aws_eks_node_group.main

  ]

}



# -----------------------------
# CoreDNS Add-on
# -----------------------------

resource "aws_eks_addon" "coredns" {


  cluster_name = aws_eks_cluster.main.name


  addon_name = "coredns"



  resolve_conflicts_on_create = "OVERWRITE"


  resolve_conflicts_on_update = "PRESERVE"



  depends_on = [

    aws_eks_node_group.main

  ]

}



# -----------------------------
# Kube Proxy Add-on
# -----------------------------

resource "aws_eks_addon" "kube_proxy" {


  cluster_name = aws_eks_cluster.main.name


  addon_name = "kube-proxy"



  resolve_conflicts_on_create = "OVERWRITE"


  resolve_conflicts_on_update = "PRESERVE"



  depends_on = [

    aws_eks_node_group.main

  ]

}
