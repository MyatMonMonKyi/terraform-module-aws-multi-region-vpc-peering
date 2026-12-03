################################################################################
# customer_profile<->account | VPC peering
################################################################################

# 1. Requester's side of the connection (creates the request)
resource "aws_vpc_peering_connection" "profile_account_peering" {
  vpc_id      = module.customer_profile_vpc.vpc_id
  peer_vpc_id = module.account_vpc.vpc_id
  auto_accept = false
  peer_region = "ap-northeast-1"

  tags = {
    Side = "Requester"
  }
}

# 2. Accepter's side of the connection (accepts the request in Tokyo)
resource "aws_vpc_peering_connection_accepter" "account_peer" {
  provider                  = aws.tokyo
  vpc_peering_connection_id = aws_vpc_peering_connection.profile_account_peering.id
  auto_accept               = true

  tags = {
    Side = "Accepter"
  }
}
# 3. Enable DNS resolution on the Requester side (runs AFTER acceptance)
resource "aws_vpc_peering_connection_options" "requester" {
  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.account_peer.id

  requester {
    allow_remote_vpc_dns_resolution = true
  }
}

# 4. Enable DNS resolution on the Accepter side (runs AFTER acceptance)
resource "aws_vpc_peering_connection_options" "accepter" {
  provider                  = aws.tokyo
  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.account_peer.id

  accepter {
    allow_remote_vpc_dns_resolution = true
  }
}

################################################################################
# customer_profile<->account | route
################################################################################
# Attaching vpc peering route to subnet1 for each private cidr block 

resource "aws_route" "profile_vpc_account_vpc_route" { 
  provider                  = aws.singapore
  count                     = length(module.customer_profile_vpc.private_route_table_ids)

  route_table_id            = module.customer_profile_vpc.private_route_table_ids[count.index]
  destination_cidr_block    = module.account_vpc.private_subnets_cidr_blocks[count.index]
  vpc_peering_connection_id = aws_vpc_peering_connection.profile_account_peering.id
}

resource "aws_route" "account_vpc_profile_vpc_route" {
  provider                  = aws.tokyo
  count                     = length(module.account_vpc.private_route_table_ids)

  route_table_id            = module.account_vpc.private_route_table_ids[count.index]
  destination_cidr_block    = module.customer_profile_vpc.private_subnets_cidr_blocks[count.index]
  vpc_peering_connection_id = aws_vpc_peering_connection.profile_account_peering.id
}

################################################################################
# account<->statement | VPC peering
################################################################################

# 1. Requester's side of the connection (creates the request)
resource "aws_vpc_peering_connection" "account_statement_peering" {
  vpc_id      = module.account_vpc.vpc_id
  region      = "ap-northeast-1"
  peer_vpc_id = module.statement_vpc.vpc_id
  auto_accept = false
  peer_region = "ap-southeast-2"

  tags = {
    Side = "Requester"
  }
}

# 2. Accepter's side of the connection (accepts the request in Tokyo)
resource "aws_vpc_peering_connection_accepter" "statement_peer" {
  provider                  = aws.sydney
  vpc_peering_connection_id = aws_vpc_peering_connection.account_statement_peering.id
  auto_accept               = true

  tags = {
    Side = "Accepter"
  }
}

# 3. Enable DNS resolution on the Requester side (runs AFTER acceptance)
resource "aws_vpc_peering_connection_options" "requester_account" {
  region                    = "ap-northeast-1"
  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.statement_peer.id

  requester {
    allow_remote_vpc_dns_resolution = true
  }
}

# 4. Enable DNS resolution on the Accepter side (runs AFTER acceptance)
resource "aws_vpc_peering_connection_options" "accepter_statement" {
  provider                  = aws.sydney
  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.statement_peer.id

  accepter {
    allow_remote_vpc_dns_resolution = true
  }
}

################################################################################
# account<->statement | route
################################################################################
# Attaching vpc peering route to subnet1 for each private cidr block 

resource "aws_route" "account_vpc_statement_vpc_route" {
  provider                  = aws.tokyo
  count                     = length(module.account_vpc.private_route_table_ids)

  route_table_id            = module.account_vpc.private_route_table_ids[count.index]
  destination_cidr_block    = module.statement_vpc.private_subnets_cidr_blocks[count.index]
  vpc_peering_connection_id = aws_vpc_peering_connection.account_statement_peering.id
}

resource "aws_route" "statement_vpc_account_vpc_route" {
  provider                  = aws.sydney
  count                     = length(module.statement_vpc.private_route_table_ids)
  
  route_table_id            = module.statement_vpc.private_route_table_ids[count.index]
  destination_cidr_block    = module.account_vpc.private_subnets_cidr_blocks[count.index]
  vpc_peering_connection_id = aws_vpc_peering_connection.account_statement_peering.id
}