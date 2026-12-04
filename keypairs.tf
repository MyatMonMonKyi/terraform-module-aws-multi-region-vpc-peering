# ################################################################################
# # key pair for private & public ec2
# ################################################################################

# locals {
#   private_ec2_key_filename = "private-ec2-ssh-key.pem"
#   public_ec2_key_filename  = "public-ec2-ssh-key.pem"
# }

# resource "tls_private_key" "private_ec2_key" {
#   algorithm = "ED25519"
# }

# resource "tls_private_key" "public_ec2_key" {
#   algorithm = "ED25519"
# }

# resource "aws_key_pair" "private_ec2_keypair" {
#   key_name   = local.private_ec2_key_filename
#   public_key = tls_private_key.private_ec2_key.public_key_openssh
# }

# resource "aws_key_pair" "public_ec2_keypair" {
#   key_name   = local.private_ec2_key_filename
#   public_key = tls_private_key.public_ec2_key.public_key_openssh
# }