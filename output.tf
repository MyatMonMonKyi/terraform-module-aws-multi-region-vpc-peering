# ################################################################################
# # private key output
# ################################################################################

# # output "private_ec2_private_key" {
# #   description = "Private key for SSH access"
# #   value       = tls_private_key.private_ec2_key.public_key_openssh
# #   sensitive   = true
# # }
# # terraform output -raw private_ec2_private_key > private-ec2-sshkey.pem
# # chmod 400 private-ec2-sshkey.pem

# # output "public_ec2_private_key" {
# #   description = "Private key for SSH access"
# #   value       = tls_private_key.public_ec2_key.public_key_openssh
# #   sensitive   = true
# # }
# # # terraform output -raw public_ec2_private_key > public-ec2-sshkey.pem
# # # chmod 400 private-ec2-sshkey.pem


#############################################################
# Outputs for Session Manager Resources
#############################################################

locals {
  instance01_id = module.customer_profile_ec2.id
  instance02_id = module.account_ec2.id
  instance03_id = module.statement_ec2.id
}
output "instance_ids" {
  description = "Instance IDs for Session Manager access"
  value = {
    instance01 = local.instance01_id
    instance02 = local.instance02_id
    instance03 = local.instance03_id

  }
}

output "session_manager_role_arn" {
  description = "ARN of the Session Manager IAM role"
  value       = aws_iam_role.session_manager_role.arn
}

output "session_manager_commands" {
  description = "AWS CLI commands to connect to instances via Session Manager"
  # Install SessionManager Plugin
  # https://docs.aws.amazon.com/systems-manager/latest/userguide/install-plugin-macos-overview.html
  value = {
    instance01 = "aws ssm start-session --target ${local.instance01_id}"
    instance02 = "aws ssm start-session --target ${local.instance02_id}"
    instance03 = "aws ssm start-session --target ${local.instance03_id}"
  }
}