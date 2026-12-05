data "aws_ami" "customer_profile_ami" {
  most_recent = true
  owners      = ["735551729366"]

  filter {
    name   = "name"
    values = ["mk-ubuntu*"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

data "aws_ami" "account_ami" {
  region      = "ap-northeast-1"
  most_recent = true
  owners      = ["735551729366"]

  filter {
    name   = "name"
    values = ["mk-ubuntu*"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

data "aws_ami" "statement_ami" {
  region      = "ap-southeast-2"
  most_recent = true
  owners      = ["735551729366"]

  filter {
    name   = "name"
    values = ["mk-ubuntu*"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

data "aws_region" "singapore" {
  provider = aws.singapore
}

data "aws_region" "tokyo" {
  provider = aws.tokyo
}

data "aws_region" "sydney" {
  provider = aws.sydney
}