terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.73.0"
    }
  }
}

provider "aws" { //Add a default provider "aws" block alongside your aliased ones
  region  = "ap-southeast-1"
  # profile = "aws-master"
}

provider "aws" {
  alias   = "singapore"
  region  = "ap-southeast-1"
  # profile = "aws-master"
}

provider "aws" {
  alias   = "tokyo"
  region  = "ap-northeast-1"
  # profile = "aws-master"
}

provider "aws" {
  alias   = "sydney"
  region  = "ap-southeast-2"
  # profile = "aws-master"
}



