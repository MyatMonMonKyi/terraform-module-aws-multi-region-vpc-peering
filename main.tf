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

  public_subnets     = var.customer_profile_vpc_public_subnets
  private_subnets    = var.customer_profile_vpc_private_subnets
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

# module "jumphost_sg" {
#   source  = "terraform-aws-modules/security-group/aws"
#   version = "6.0.0"

#   name          = var.jumphost_sg_name
#   description   = var.jumphost_sg_description
#   vpc_id        = module.customer_profile_vpc.vpc_id
#   ingress_rules = var.jumphost_sg_ingress_rules
#   egress_rules  = var.jumphost_sg_egress_rules
#   tags = {
#     Name = var.jumphost_sg_name
#   }
# }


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

################################################################################
# ec2
################################################################################
module "customer_profile_ec2" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.4.1"
  providers = {
    aws = aws.singapore
  }
  name                   = var.customer_profile_ec2_name
  ami                    = data.aws_ami.customer_profile_ami.id
  iam_instance_profile   = aws_iam_instance_profile.session_manager_profile.name
  vpc_security_group_ids = [module.profile_sg.id]
  subnet_id              = module.customer_profile_vpc.private_subnets[0]
  create_security_group  = false
  # user_data_replace_on_change = true

  user_data = templatefile("${path.module}/templates/customer_profile.sh.tftpl", {
    instance_name = var.customer_profile_ec2_name
    listen_addr   = var.customer_profile_ec2_listen_addr
    message       = var.customer_profile_ec2_message
    ///////////////////////////////////////////////////////
    # upstream_url = ""
    upstream_url  = "http://account.${local.route53_private_zone_name}"
  })
}

module "account_ec2" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.4.1"
  providers = {
    aws = aws.tokyo
  }
  name                   = var.account_ec2_name
  ami                    = data.aws_ami.account_ami.id
  iam_instance_profile   = aws_iam_instance_profile.session_manager_profile.name
  # key_name               = aws_key_pair.private_ec2_keypair.key_name 
  vpc_security_group_ids = [module.account_sg.id]
  subnet_id              = module.account_vpc.private_subnets[0]
  create_security_group  = false
  # user_data_replace_on_change = true

  user_data = templatefile("${path.module}/templates/account.sh.tftpl", {
    instance_name = var.account_ec2_name
    listen_addr   = var.account_ec2_listen_addr
    message       = var.account_ec2_message
    ///////////////////////////////////////////////////////
    # upstream_url = ""
    upstream_url  = "http://statement.${local.route53_private_zone_name}"
  })

  depends_on = [
      aws_iam_instance_profile.session_manager_profile 
  ]
}

module "statement_ec2" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.4.1"
  providers = {
    aws = aws.sydney
  }
  name                   = var.statement_ec2_name
  ami                    = data.aws_ami.statement_ami.id
  iam_instance_profile   = aws_iam_instance_profile.session_manager_profile.name
  # key_name               = aws_key_pair.private_ec2_keypair.key_name 
  vpc_security_group_ids = [module.statement_sg.id]
  subnet_id              = module.statement_vpc.private_subnets[0]
  create_security_group  = false
  #user_data_replace_on_change = true

  user_data = templatefile("${path.module}/templates/statement.sh.tftpl", {
    instance_name = var.statement_ec2_name
    listen_addr   = var.statement_ec2_listen_addr
    message       = var.statement_ec2_message
    ///////////////////////////////////////////////////////
    upstream_url = ""
    }
  )

  depends_on = [ 
    aws_iam_instance_profile.session_manager_profile 
  ]
}

################################################################################
# ALB
################################################################################

module "internet_alb" {
  source  = "terraform-aws-modules/alb/aws"
  version = "10.5.1"

  providers = {
    aws = aws.singapore
  }

  name = "internet-alb"
  # load_balancer_type         = "application"
  internal              = false
  vpc_id                = module.customer_profile_vpc.vpc_id
  subnets               = module.customer_profile_vpc.public_subnets
  create_security_group = false
  security_groups       = [module.internet_alb_sg.id]
  # drop_invalid_header_fields = true
  # enable_http2               = true
  enable_deletion_protection = false

  listeners     = local.internet_alb_listeners
  target_groups = local.internet_alb_target_groups

  # depends_on = [
  #   aws_route.customer_to_account_subnet_1,
  #   aws_route.customer_to_account_subnet_2,
  #   aws_route.account_to_customer_subnet_1,
  #   aws_route.account_to_customer_subnet_2,
  #   aws_route.account_to_statement_subnet_1,
  #   aws_route.account_to_statement_subnet_2,
  #   aws_route.statement_to_account_subnet_1,
  #   aws_route.statement_to_account_subnet_2,
  # ]
}

module "account_alb" {
  source  = "terraform-aws-modules/alb/aws"
  version = "10.5.1"

  providers = {
    aws = aws.tokyo
  }

  name = "account-alb"
  # load_balancer_type         = "application"
  internal              = true
  vpc_id                = module.account_vpc.vpc_id
  subnets               = module.account_vpc.private_subnets
  create_security_group = false
  security_groups       = [module.account_alb_sg.id]
  # drop_invalid_header_fields = true
  # enable_http2               = true
  enable_deletion_protection = false

  listeners     = local.account_alb_listeners
  target_groups = local.account_alb_target_groups

  # depends_on = [
  #   aws_route.customer_to_account_subnet_1,
  #   aws_route.customer_to_account_subnet_2,
  #   aws_route.account_to_customer_subnet_1,
  #   aws_route.account_to_customer_subnet_2,
  #   aws_route.account_to_statement_subnet_1,
  #   aws_route.account_to_statement_subnet_2,
  #   aws_route.statement_to_account_subnet_1,
  #   aws_route.statement_to_account_subnet_2,
  # ]
}

module "statement_alb" {
  source  = "terraform-aws-modules/alb/aws"
  version = "10.5.1"

  providers = {
    aws = aws.sydney
  }

  name = "statement-alb"
  # load_balancer_type         = "application"
  internal              = true
  vpc_id                = module.statement_vpc.vpc_id
  subnets               = module.statement_vpc.private_subnets
  create_security_group = false
  security_groups       = [module.statement_alb_sg.id]
  # drop_invalid_header_fields = true
  # enable_http2               = true
  enable_deletion_protection = false

  listeners     = local.statement_alb_listeners
  target_groups = local.statement_alb_target_groups

  # depends_on = [
  #   aws_route.customer_to_account_subnet_1,
  #   aws_route.customer_to_account_subnet_2,
  #   aws_route.account_to_customer_subnet_1,
  #   aws_route.account_to_customer_subnet_2,
  #   aws_route.account_to_statement_subnet_1,
  #   aws_route.account_to_statement_subnet_2,
  #   aws_route.statement_to_account_subnet_1,
  #   aws_route.statement_to_account_subnet_2,
  # ]
}


################################################################################
# route53_private_zone
################################################################################

module "route53_private_zone" {
  source  = "terraform-aws-modules/route53/aws"
  version = "6.5.1"

  providers = {
    aws = aws.singapore
  }

  name    = local.route53_private_zone_name
  comment = var.route53_private_zone_comment
  vpc     = local.route53_private_zone_vpcs
  records = local.route53_private_zone_records
}