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
# jumphost_sg
################################################################################
variable "jumphost_sg_name" {
  description = "Name of security group"
  type        = string
  default     = ""
}

variable "jumphost_sg_description" {
  description = "Description of security group"
  type        = string
  default     = null
}

################################################################################
# jumphost_sg_ingress_rules
################################################################################

variable "jumphost_sg_ingress_rules" {
  description = "Map of ingress rules to add to the security group"
  type = map(object({
    name = optional(string)

    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
    from_port                    = optional(number)
    ip_protocol                  = optional(string, "tcp")
    prefix_list_id               = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string), {})
    to_port                      = optional(number)
  }))
  default = {
    ssh = {
      cidr_ipv4   = "0.0.0.0/0"
      description = "Allow SSH Access to jumphost"
      from_port   = 22
      to_port     = 22
      ip_protocol = "tcp"
    }
    icmp = {
      cidr_ipv4   = "0.0.0.0/0"
      description = "Allow ICMP Access to jumphost"
      from_port   = 8
      to_port     = 0
      ip_protocol = "icmp"
    }
  }
}

################################################################################
# jumphost_sg_egress_rules
################################################################################

variable "jumphost_sg_egress_rules" {
  description = "Map of egress rules to add to the security group"
  type = map(object({
    name = optional(string)

    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
    from_port                    = optional(number)
    ip_protocol                  = optional(string, "tcp")
    prefix_list_id               = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string), {})
    to_port                      = optional(number)
  }))
  default = {
    all_allow = {
      cidr_ipv4   = "0.0.0.0/0"
      description = "Allowing All Outbound Traffic"
      ip_protocol = "-1"
    }
  }
}

################################################################################
# internet_alb_sg
################################################################################
variable "internet_alb_sg_name" {
  description = "Name of security group"
  type        = string
  default     = ""
}
variable "internet_alb_sg_description" {
  description = "Description of security group"
  type        = string
  default     = null
}

################################################################################
# internet_alb_sg_ingress_rules
################################################################################

variable "internet_alb_sg_ingress_rules" {
  description = "Map of ingress rules to add to the security group"
  type = map(object({
    name = optional(string)

    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
    from_port                    = optional(number)
    ip_protocol                  = optional(string, "tcp")
    prefix_list_id               = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string), {})
    to_port                      = optional(number)
  }))
  default = {
    http = {
      cidr_ipv4   = "0.0.0.0/0"
      description = "Allow HTTP Access to internet_alb"
      from_port   = 80
      to_port     = 80
      ip_protocol = "tcp"
    }
    https = {
      cidr_ipv4   = "0.0.0.0/0"
      description = "Allow HTTPs Access to internet_alb"
      from_port   = 443
      to_port     = 443
      ip_protocol = "tcp"
    }
  }
}

################################################################################
# internet_alb_sg_egress_rules
################################################################################

variable "internet_alb_sg_egress_rules" {
  description = "Map of egress rules to add to the security group"
  type = map(object({
    name = optional(string)

    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
    from_port                    = optional(number)
    ip_protocol                  = optional(string, "tcp")
    prefix_list_id               = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string), {})
    to_port                      = optional(number)
  }))
  default = {
    to_profile = {
      cidr_ipv4   = "0.0.0.0/0"
      description = "Allowing 9090 TCP to Profile"
      ip_protocol = "tcp"
      to_port     = 9090
      from_port   = 9090
      // referenced_security_group_id = "value"
    }
  }
}

################################################################################
# profile_sg
################################################################################
variable "profile_sg_name" {
  description = "Name of security group"
  type        = string
  default     = ""
}
variable "profile_sg_description" {
  description = "Description of security group"
  type        = string
  default     = null
}


################################################################################
# profile_sg_ingress_rules
################################################################################

variable "profile_sg_static_ingress_rules" {
  description = "Static ingress rules for profile SG"
  type = map(object({
    name = optional(string)

    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
    from_port                    = optional(number)
    ip_protocol                  = optional(string, "tcp")
    prefix_list_id               = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string), {})
    to_port                      = optional(number)
  }))
  default = {}
}

locals {
  profile_sg_ingress_rules = merge(
    var.profile_sg_static_ingress_rules,
    {
      from_alb = {
        description                  = "Allow traffic from Internet ALB"
        from_port                    = 9090
        to_port                      = 9090
        ip_protocol                  = "tcp"
        referenced_security_group_id = module.internet_alb_sg.id
      }
      ssh_rom_jumphost = {
        description                  = "Allow SSH from Jumphost"
        from_port                    = 22
        to_port                      = 22
        ip_protocol                  = "tcp"
        referenced_security_group_id = module.jumphost_sg.id
      }
      icmp_from_jumphost = {
        description                  = "Allow ICMP from Jumphost"
        from_port                    = 8
        to_port                      = 0
        ip_protocol                  = "icmp"
        referenced_security_group_id = module.jumphost_sg.id
      }
    }
  )
}
################################################################################
# profile_sg_egress_rules
################################################################################

variable "profile_sg_egress_rules" {
  description = "Map of egress rules to add to the security group"
  type = map(object({
    name = optional(string)

    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
    from_port                    = optional(number)
    ip_protocol                  = optional(string, "tcp")
    prefix_list_id               = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string), {})
    to_port                      = optional(number)
  }))
  default = {
    all_allow = {
      cidr_ipv4   = "0.0.0.0/0"
      description = "Allowing all"
      ip_protocol = "-1"
    }
  }
}

################################################################################
# account_alb_sg
################################################################################
variable "account_alb_sg_name" {
  description = "Name of security group"
  type        = string
  default     = ""
}
variable "account_alb_sg_description" {
  description = "Description of security group"
  type        = string
  default     = null
}

################################################################################
# account_alb_sg_ingress_rules
################################################################################

variable "account_alb_sg_static_ingress_rules" {
  description = "Static ingress rules for account_alb SG"
  type = map(object({
    name = optional(string)

    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
    from_port                    = optional(number)
    ip_protocol                  = optional(string, "tcp")
    prefix_list_id               = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string), {})
    to_port                      = optional(number)
  }))
  default = {}
}
locals {
  account_alb_sg_ingress_rules = merge(
    var.account_alb_sg_static_ingress_rules,
    {
      http_from_profile = {
        description = "Allow traffic from Profile"
        from_port   = 80 # Change to your app port
        to_port     = 80
        ip_protocol = "tcp"
        cidr_ipv4   = module.customer_profile_vpc.private_subnets_cidr_blocks[0]
      }
    }
  )
}
################################################################################
# account_alb_sg_egress_rules
################################################################################

variable "account_alb_sg_static_egress_rules" {
  description = "Map of egress rules to add to the security group"
  type = map(object({
    name = optional(string)

    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
    from_port                    = optional(number)
    ip_protocol                  = optional(string, "tcp")
    prefix_list_id               = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string), {})
    to_port                      = optional(number)
  }))
  default = {}
}

locals {
  account_sg_static_egress_rules = merge(
    var.account_alb_sg_static_egress_rules,
    {
      to_statement = {
        referenced_security_group_id = module.account_sg.id
        description                  = "Allowing 9091 TCP to Account"
        ip_protocol                  = "tcp"
        to_port                      = 9091
        from_port                    = 9091
      }
    }
  )
}

################################################################################
# account_sg
################################################################################
variable "account_sg_name" {
  description = "Name of security group"
  type        = string
  default     = ""
}
variable "account_sg_description" {
  description = "Description of security group"
  type        = string
  default     = null
}

################################################################################
# account_sg_ingress_rules
################################################################################

variable "account_sg_static_ingress_rules" {
  description = "Static ingress rules for account SG"
  type = map(object({
    name = optional(string)

    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
    from_port                    = optional(number)
    ip_protocol                  = optional(string, "tcp")
    prefix_list_id               = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string), {})
    to_port                      = optional(number)
  }))
  default = {}
}

locals {
  account_sg_ingress_rules = merge(
    var.account_sg_static_ingress_rules,
    {
      from_account_alb = {
        description                  = "Allow traffic from Account ALB"
        from_port                    = 9091 # Change to your app port
        to_port                      = 9091
        ip_protocol                  = "tcp"
        referenced_security_group_id = module.account_alb_sg.id
      }
      ssh_from_profile = {
        description = "Allow SSH from Customer Profile subnet1"
        cidr_ipv4   = module.customer_profile_vpc.private_subnets_cidr_blocks[0]
        ip_protocol = "tcp"
        from_port   = 22
        to_port     = 22
      }
      icmp_from_profile = {
        description = "Allow ICMP from Customer Profile subnet1"
        cidr_ipv4   = module.customer_profile_vpc.private_subnets_cidr_blocks[0]
        ip_protocol = "icmp"
        from_port   = 8
        to_port     = 0
      }
    }
  )
}
################################################################################
# account_sg_egress_rules
################################################################################

variable "account_sg_egress_rules" {
  description = "Map of egress rules to add to the security group"
  type = map(object({
    name = optional(string)

    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
    from_port                    = optional(number)
    ip_protocol                  = optional(string, "tcp")
    prefix_list_id               = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string), {})
    to_port                      = optional(number)
  }))
  default = {
    all_allow = {
      cidr_ipv4   = "0.0.0.0/0"
      description = "Allowing all"
      ip_protocol = "-1"
    }
  }
}

################################################################################
# statement_alb_sg
################################################################################
variable "statement_alb_sg_name" {
  description = "Name of security group"
  type        = string
  default     = ""
}
variable "statement_alb_sg_description" {
  description = "Description of security group"
  type        = string
  default     = null
}

################################################################################
# statement_alb_sg_ingress_rules
################################################################################

variable "statement_alb_sg_static_ingress_rules" {
  description = "Static ingress rules for account_alb SG"
  type = map(object({
    name = optional(string)

    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
    from_port                    = optional(number)
    ip_protocol                  = optional(string, "tcp")
    prefix_list_id               = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string), {})
    to_port                      = optional(number)
  }))
  default = {}
}
locals {
  statement_alb_sg_ingress_rules = merge(
    var.statement_alb_sg_static_ingress_rules,
    {
      http_from_account = {
        description = "Allow traffic from Account"
        from_port   = 80 # Change to your app port
        to_port     = 80
        ip_protocol = "tcp"
        cidr_ipv4   = module.account_vpc.private_subnets_cidr_blocks[0]
      }
    }
  )
}
################################################################################
# statement_alb_sg_egress_rules
################################################################################

variable "statement_alb_sg_static_egress_rules" {
  description = "Map of egress rules to add to the security group"
  type = map(object({
    name = optional(string)

    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
    from_port                    = optional(number)
    ip_protocol                  = optional(string, "tcp")
    prefix_list_id               = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string), {})
    to_port                      = optional(number)
  }))
  default = {}
}

locals {
  statement_alb_sg_egress_rules = merge(
    var.statement_alb_sg_static_egress_rules,
    {
      to_statement = {
        referenced_security_group_id = module.statement_sg.id
        description                  = "Allowing 9092 TCP to Statement"
        ip_protocol                  = "tcp"
        to_port                      = 9092
        from_port                    = 9092
      }
    }
  )
}

################################################################################
# statement_sg
################################################################################
variable "statement_sg_name" {
  description = "Name of security group"
  type        = string
  default     = ""
}
variable "statement_sg_description" {
  description = "Description of security group"
  type        = string
  default     = null
}

################################################################################
# statement_sg_ingress_rules
################################################################################

variable "statement_sg_static_ingress_rules" {
  description = "Static ingress rules for statement SG"
  type = map(object({
    name = optional(string)

    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
    from_port                    = optional(number)
    ip_protocol                  = optional(string, "tcp")
    prefix_list_id               = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string), {})
    to_port                      = optional(number)
  }))
  default = {}
}

locals {
  statement_sg_ingress_rules = merge(
    var.statement_sg_static_ingress_rules,
    {
      from_statement_alb = {
        description                  = "Allow traffic from Statement ALB"
        from_port                    = 9092
        to_port                      = 9092
        ip_protocol                  = "tcp"
        referenced_security_group_id = module.statement_sg.id
      }
      ssh_from_account = {
        description = "Allow SSH from Account subnet1"
        cidr_ipv4   = module.customer_profile_vpc.private_subnets_cidr_blocks[0]
        ip_protocol = "tcp"
        from_port   = 22
        to_port     = 22
      }
      icmp_from_account = {
        description = "Allow SSH from Account subnet1"
        cidr_ipv4   = module.account_vpc.private_subnets_cidr_blocks[0]
        ip_protocol = "icmp"
        from_port   = 8
        to_port     = 0
      }
    }
  )
}
################################################################################
# statement_sg_egress_rules
################################################################################

variable "statement_sg_egress_rules" {
  description = "Map of egress rules to add to the security group"
  type = map(object({
    name = optional(string)

    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
    from_port                    = optional(number)
    ip_protocol                  = optional(string, "tcp")
    prefix_list_id               = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string), {})
    to_port                      = optional(number)
  }))
  default = {
    all_allow = {
      cidr_ipv4   = "0.0.0.0/0"
      description = "Allowing all"
      ip_protocol = "-1"
    }
  }
}
# 
