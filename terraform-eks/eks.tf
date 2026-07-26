module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = local.name
  kubernetes_version = "1.33"

  endpoint_public_access = true
  endpoint_private_access = true

  enable_cluster_creator_admin_permissions = true

  #EKS Addons

  addons = {
    coredns = {
      most-recent = true
    }
    kube-proxy = {
      most-recent = true
    }
    vpc-cni = {
      most-recent = true
    }
    eks-pod-identity-agent = {
      most-recent = true
      before_compute = true
    }
  }


  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets
  control_plane_subnet_ids = module.vpc.intra_subnets


   eks_managed_node_groups = {
    cluster-ng = {
      min_size     = 2
      max_size     = 3
      desired_size = 2

      instance_types = ["t2.medium"]
      capacity_type = "SPOT"
    }
  }

  tags = {
    Environment = local.env
    Terraform   = "true"
  }
}