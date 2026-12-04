source "amazon-ebs" "ubuntu-singapore" {
  ami_name = "${var.owner}-ubuntu-fake-service-sgp-{{timestamp}}"
  region = var.aws_region[0]
  instance_type = var.aws_instance_type
#   ami_groups = ["all"] # makes AMI public
  tags = {
    Name = "${var.owner}-ubuntu-fake-service-sgp"
  }
  source_ami_filter {
      filters = {
        virtualization-type = "hvm"
        name = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
        // name = "ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"
        // name = "ubuntu/images/*ubuntu-bionic-18.04-amd64-server-*"
        root-device-type = "ebs"
      }
      owners = ["099720109477"]
      most_recent = true
  }
  communicator = "ssh"
  ssh_username = "ubuntu"
}
source "amazon-ebs" "ubuntu-tokyo" {
  ami_name = "${var.owner}-ubuntu-fake-service-tyo-{{timestamp}}"
  region = var.aws_region[1]
  instance_type = var.aws_instance_type
#   ami_groups = ["all"] # makes AMI public
  tags = {
    Name = "${var.owner}-ubuntu-fake-service-tyo"
  }
  source_ami_filter {
      filters = {
        virtualization-type = "hvm"
        name = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
        // name = "ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"
        // name = "ubuntu/images/*ubuntu-bionic-18.04-amd64-server-*"
        root-device-type = "ebs"
      }
      owners = ["099720109477"]
      most_recent = true
  }
  communicator = "ssh"
  ssh_username = "ubuntu"
}
source "amazon-ebs" "ubuntu-sydney" {
  ami_name = "${var.owner}-ubuntu-fake-service-syd-{{timestamp}}"
  region = var.aws_region[2]
  instance_type = var.aws_instance_type
#   ami_groups = ["all"] # makes AMI public
  tags = {
    Name = "${var.owner}-ubuntu-fake-service-syd"
  }
  source_ami_filter {
      filters = {
        virtualization-type = "hvm"
        name = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
        // name = "ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"
        // name = "ubuntu/images/*ubuntu-bionic-18.04-amd64-server-*"
        root-device-type = "ebs"
      }
      owners = ["099720109477"]
      most_recent = true
  }
  communicator = "ssh"
  ssh_username = "ubuntu"
}
build {
  sources = [
    "source.amazon-ebs.ubuntu-singapore",
    "source.amazon-ebs.ubuntu-tokyo",
    "source.amazon-ebs.ubuntu-sydney"
  ]

  provisioner "shell" {
    inline = [
      "sleep 10",
      "set -e",
      #"sudo snap remove amazon-ssm-agent"
      "sudo apt-get update -y && sudo apt-get install -y unzip curl",
      "curl -fSL -o /tmp/fake_service_linux_amd64.zip https://github.com/nicholasjackson/fake-service/releases/download/v0.26.2/fake_service_linux_amd64.zip",
      "unzip -o /tmp/fake_service_linux_amd64.zip -d /tmp/fake-service",
      "sudo mv /tmp/fake-service/fake-service /home/ubuntu/fake-service",
      "sudo chmod 0755 /home/ubuntu/fake-service",
      "rm -rf /tmp/fake_service_linux_amd64.zip /tmp/fake-service",
    ]
  }
}
