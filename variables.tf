################################################################################
# customer_profile_vpc
################################################################################
variable "customer_profile_vpc_name" {
  description = "Name to be used on all the resources as identifier"
  type        = string
  default     = ""
}

variable "customer_profile_vpc_cidr" {
  description = "(Optional) The IPv4 CIDR block for the VPC. CIDR can be explicitly set or it can be derived from IPAM using `ipv4_netmask_length` & `ipv4_ipam_pool_id`"
  type        = string
  default     = "10.0.0.0/16"
}

variable "customer_profile_vpc_azs" {
  description = "A list of availability zones names or ids in the region"
  type        = list(string)
  default     = []
}

variable "customer_profile_vpc_public_subnets" {
  description = "A list of public subnets inside the VPC"
  type        = list(string)
  default     = []
}

variable "customer_profile_vpc_private_subnets" {
  description = "A list of private subnets inside the VPC"
  type        = list(string)
  default     = []
}

################################################################################
# account_vpc
################################################################################
variable "account_vpc_name" {
  description = "Name to be used on all the resources as identifier"
  type        = string
  default     = ""
}

variable "account_vpc_cidr" {
  description = "(Optional) The IPv4 CIDR block for the VPC. CIDR can be explicitly set or it can be derived from IPAM using `ipv4_netmask_length` & `ipv4_ipam_pool_id`"
  type        = string
  default     = "10.0.0.0/16"
}

variable "account_vpc_azs" {
  description = "A list of availability zones names or ids in the region"
  type        = list(string)
  default     = []
}

variable "account_vpc_public_subnets" {
  description = "A list of public subnets inside the VPC"
  type        = list(string)
  default     = []
}

variable "account_vpc_private_subnets" {
  description = "A list of private subnets inside the VPC"
  type        = list(string)
  default     = []
}

variable "account_vpc_enable_nat_gateway" {
  description = "Should be true if you want to provision NAT Gateways for each of your private networks"
  type        = bool
  default     = true
}

################################################################################
# statement_vpc
################################################################################
variable "statement_vpc_name" {
  description = "Name to be used on all the resources as identifier"
  type        = string
  default     = ""
}

variable "statement_vpc_cidr" {
  description = "(Optional) The IPv4 CIDR block for the VPC. CIDR can be explicitly set or it can be derived from IPAM using `ipv4_netmask_length` & `ipv4_ipam_pool_id`"
  type        = string
  default     = "10.0.0.0/16"
}

variable "statement_vpc_azs" {
  description = "A list of availability zones names or ids in the region"
  type        = list(string)
  default     = []
}

variable "statement_vpc_public_subnets" {
  description = "A list of public subnets inside the VPC"
  type        = list(string)
  default     = []
}

variable "statement_vpc_private_subnets" {
  description = "A list of private subnets inside the VPC"
  type        = list(string)
  default     = []
}

variable "statement_vpc_enable_nat_gateway" {
  description = "Should be true if you want to provision NAT Gateways for each of your private networks"
  type        = bool
  default     = true
}

################################################################################
# customer_profile_instance
################################################################################

variable "customer_profile_ec2_name" {
  description = "Name to be used on EC2 instance created"
  type        = string
  default     = ""
}

variable "customer_profile_ec2_listen_addr" {
  description = "Listen Address of EC2"
  type        = string
  default     = "0.0.0.0:9090"
}

variable "customer_profile_ec2_message" {
  description = "Message of EC2"
  type        = string
  default     = "HelloCloudBank | Retail Banking | Customer Profile Instance"
}

################################################################################
# account_instance
################################################################################

variable "account_ec2_name" {
  description = "Name to be used on EC2 instance created"
  type        = string
  default     = ""
}

variable "account_ec2_listen_addr" {
  description = "Listen Address of EC2"
  type        = string
  default     = "0.0.0.0:9091"
}

variable "account_ec2_message" {
  description = "Message of EC2"
  type        = string
  default     = "HelloCloudBank | Retail Banking | Account Instance"
}

################################################################################
# statement_instance
################################################################################

variable "statement_ec2_name" {
  description = "Name to be used on EC2 instance created"
  type        = string
  default     = ""
}

variable "statement_ec2_listen_addr" {
  description = "Listen Address of EC2"
  type        = string
  default     = "0.0.0.0:9092"
}

variable "statement_ec2_message" {
  description = "Message of EC2"
  type        = string
  default     = "HelloCloudBank | Retail Banking | Statement Instance"
}

################################################################################
# ALB target health checks and TLS policy
################################################################################
locals {
  alb_health_check = {
    path                = "/health"
    protocol            = "HTTP"
    port                = "traffic-port"
    matcher             = "200"
    healthy_threshold   = 2
    unhealthy_threshold = 3
  }

  # alb_ssl_policy = "ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09"
}

################################################################################
# ALB 
################################################################################

locals {
  internet_alb_listeners = {
    http = {
      port     = 80
      protocol = "HTTP"
      forward = {
        target_group_key = "app"
      }
    }
  }
  internet_alb_target_groups = {
    app = {
      name              = "customer-profile-tg"
      port              = 9090
      protocol          = "HTTP"
      target_type       = "instance"
      # create_attachment = false
      target_id    = module.customer_profile_ec2.id

      health_check = local.alb_health_check
    }
  }
}

locals {
  account_alb_listeners = {
    http = {
      port     = 80
      protocol = "HTTP"
      forward = {
        target_group_key = "app"
      }
    }
  }
  account_alb_target_groups = {
    app = {
      name              = "account-tg"
      port              = 9091
      protocol          = "HTTP"
      target_type       = "instance"
      # create_attachment = false
      target_id    = module.account_ec2.id
      health_check = local.alb_health_check
    }
  }
}

locals {
  statement_alb_listeners = {
    http = {
      port     = 80
      protocol = "HTTP"
      forward = {
        target_group_key = "app"
      }
    }
  }
  statement_alb_target_groups = {
    app = {
      name              = "statement-tg"
      port              = 9092
      protocol          = "HTTP"
      target_type       = "instance"
      # create_attachment = false
      target_id    = module.statement_ec2.id
      health_check = local.alb_health_check
    }
  }
}

################################################################################
# route53_private_zone
################################################################################

variable "route53_private_zone_name" {
  description = "Private hosted zone name for service discovery"
  type        = string
  default     = "mklab.io"
  nullable    = false
}

variable "route53_private_zone_comment" {
  description = "Comment for the private hosted zone"
  type        = string
  default     = "Private service discovery across three service VPCs from multi-region."
}

locals {
  route53_private_zone_name = trimsuffix(var.route53_private_zone_name, ".")

  route53_private_zone_vpcs = {
    customer_profile = {
      vpc_id     = module.customer_profile_vpc.vpc_id
      vpc_region = data.aws_region.singapore.region
    }
    account = {
      vpc_id     = module.account_vpc.vpc_id
      vpc_region = data.aws_region.tokyo.region
    }
    statement = {
      vpc_id     = module.statement_vpc.vpc_id
      vpc_region = data.aws_region.sydney.region
    }
  }

  route53_private_zone_records = {
    account = {
      type = "A"
      alias = {
        name                   = module.account_alb.dns_name
        zone_id                = module.account_alb.zone_id
        evaluate_target_health = true
      }
    }
    statement = {
      type = "A"
      alias = {
        name                   = module.statement_alb.dns_name
        zone_id                = module.statement_alb.zone_id
        evaluate_target_health = true
      }
    }
  }
}