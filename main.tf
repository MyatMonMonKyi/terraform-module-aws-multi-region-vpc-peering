# terraform {
#   cloud {
#     organization = "mk-hc-tfc"

#     workspaces {
#       name = "your-workspace-name"
#     }
#   }
# }

################################################################################
# vpc
################################################################################

module "customer_profile_vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.7.3" # pin to exact version - HashiCorp Recommendation
  #   version = "~> 6.7.1" # >= 6.7.1, < 6.8.0 - accept patch releases within the same minior
  #   version = "~> 6.7" # >= 6.7.0, < 7.0.0 - accept minor and patch releases within the major version
  #   version = ">= 6.7.1" # Any later version, including new majors

  providers = {
    aws = aws.singapore
  }

  name = var.customer_profile_vpc_name
  cidr = var.customer_profile_vpc_cidr
  azs  = var.customer_profile_vpc_azs

  public_subnets  = var.customer_profile_vpc_public_subnets
  private_subnets = var.customer_profile_vpc_private_subnets
  enable_nat_gateway = true
  single_nat_gateway = true //Create only 1 private table and 1 NGW
}


module "account_vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.7.3" # pin to exact version - HashiCorp Recommendation

  providers = {
    aws = aws.tokyo
  }

  name = var.account_vpc_name
  cidr = var.account_vpc_cidr
  azs  = var.account_vpc_azs

  public_subnets  = var.account_vpc_public_subnets
  private_subnets = var.account_vpc_private_subnets
  //enable_nat_gateway = var.account_vpc_enable_nat_gateway
  enable_nat_gateway = true
  single_nat_gateway = true //Create only 1 private table and 1 NGW
}


module "statement_vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.7.3" # pin to exact version - HashiCorp Recommendation

  providers = {
    aws = aws.sydney
  }

  name = var.statement_vpc_name
  cidr = var.statement_vpc_cidr
  azs  = var.statement_vpc_azs

  public_subnets  = var.statement_vpc_public_subnets
  private_subnets = var.statement_vpc_private_subnets
  //enable_nat_gateway = var.statement_vpc_enable_nat_gateway
  enable_nat_gateway = true
  single_nat_gateway = true //Create only 1 private table and 1 NGW
}

################################################################################
# security group
################################################################################

module "jumphost_sg" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "6.0.0"

  name          = var.jumphost_sg_name
  description   = var.jumphost_sg_description
  vpc_id        = module.customer_profile_vpc.vpc_id
  ingress_rules = var.jumphost_sg_ingress_rules
  egress_rules  = var.jumphost_sg_egress_rules
  tags = {
    Name = var.jumphost_sg_name
  }
}


module "internet_alb_sg" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "6.0.0"

  name          = var.internet_alb_sg_name
  description   = var.internet_alb_sg_description
  vpc_id        = module.customer_profile_vpc.vpc_id
  ingress_rules = var.internet_alb_sg_ingress_rules
  egress_rules  = var.internet_alb_sg_egress_rules
  tags = {
    Name = var.internet_alb_sg_name
  }
}

module "profile_sg" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "6.0.0"

  name          = var.profile_sg_name
  description   = var.profile_sg_description
  vpc_id        = module.customer_profile_vpc.vpc_id
  ingress_rules = local.profile_sg_ingress_rules
  egress_rules  = var.profile_sg_egress_rules
  tags = {
    Name = var.profile_sg_name
  }

}

module "account_alb_sg" {
  source        = "terraform-aws-modules/security-group/aws"
  version       = "6.0.0"
  region        = "ap-northeast-1"
  name          = var.account_alb_sg_name
  description   = var.account_alb_sg_description
  vpc_id        = module.account_vpc.vpc_id
  ingress_rules = local.account_alb_sg_ingress_rules
  egress_rules  = local.account_sg_static_egress_rules
  tags = {
    Name = var.account_alb_sg_name
  }

}

module "account_sg" {
  source        = "terraform-aws-modules/security-group/aws"
  version       = "6.0.0"
  region        = "ap-northeast-1"
  name          = var.account_sg_name
  description   = var.account_sg_description
  vpc_id        = module.account_vpc.vpc_id
  ingress_rules = local.account_sg_ingress_rules
  egress_rules  = var.account_sg_egress_rules
  tags = {
    Name = var.account_sg_name
  }

}

module "statement_alb_sg" {
  source        = "terraform-aws-modules/security-group/aws"
  version       = "6.0.0"
  region        = "ap-southeast-2"
  name          = var.statement_alb_sg_name
  description   = var.statement_alb_sg_description
  vpc_id        = module.statement_vpc.vpc_id
  ingress_rules = local.statement_alb_sg_ingress_rules
  egress_rules  = local.statement_alb_sg_egress_rules
  tags = {
    Name = var.statement_alb_sg_name
  }

}

module "statement_sg" {
  source        = "terraform-aws-modules/security-group/aws"
  version       = "6.0.0"
  region        = "ap-southeast-2"
  name          = var.statement_sg_name
  description   = var.statement_sg_description
  vpc_id        = module.statement_vpc.vpc_id
  ingress_rules = local.statement_sg_ingress_rules
  egress_rules  = var.statement_sg_egress_rules
  tags = {
    Name = var.statement_sg_name
  }
}
