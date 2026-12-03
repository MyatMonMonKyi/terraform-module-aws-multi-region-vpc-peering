# ################################################################################
# # profile_vpc_regional_nat
# ################################################################################

# resource "aws_nat_gateway" "customer_profile_regional_nat" {
#   provider = aws.singapore

#   vpc_id            = module.customer_profile_vpc.vpc_id
#   availability_mode = "regional"

#   tags = {
#     Name = "${var.customer_profile_vpc_name}-regional-nat"
#   }
# }

# resource "aws_route" "customer_profile_nat_route" {
#   provider = aws.singapore
#   count    = length(module.customer_profile_vpc.private_route_table_ids)

#   route_table_id         = module.customer_profile_vpc.private_route_table_ids[count.index]
#   destination_cidr_block = "0.0.0.0/0"
#   nat_gateway_id         = aws_nat_gateway.customer_profile_regional_nat.id
# }

# ################################################################################
# # account_vpc_regional_nat
# ################################################################################

# resource "aws_nat_gateway" "account_regional_nat" {
#   provider = aws.tokyo

#   vpc_id            = module.account_vpc.vpc_id
#   availability_mode = "regional"

#   tags = {
#     Name = "${var.account_vpc_name}-regional-nat"
#   }
# }

# resource "aws_route" "account_private" {
#   provider = aws.tokyo
#   count    = length(module.account_vpc.private_route_table_ids)

#   route_table_id         = module.account_vpc.private_route_table_ids[count.index]
#   destination_cidr_block = "0.0.0.0/0"
#   nat_gateway_id         = aws_nat_gateway.account_regional_nat.id
# }

# ################################################################################
# # statement_vpc_regional_nat
# ################################################################################

# resource "aws_nat_gateway" "statement_regional_nat" {
#   provider = aws.sydney

#   vpc_id            = module.statement_vpc.vpc_id
#   availability_mode = "regional"

#   tags = {
#     Name = "${var.statement_vpc_name}-regional-nat"
#   }
# }

# resource "aws_route" "statement_private" {
#   provider = aws.sydney
#   count    = length(module.statement_vpc.private_route_table_ids)

#   route_table_id         = module.statement_vpc.private_route_table_ids[count.index]
#   destination_cidr_block = "0.0.0.0/0"
#   nat_gateway_id         = aws_nat_gateway.statement_regional_nat.id
# }