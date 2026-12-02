resource "aws_instance" "good" {
  ami                         = "ami-0ff8a91507f77f867"
  instance_type               = "t2.small"
  associate_public_ip_address = false

  vpc_security_group_ids = ["sg-12345678901234567"]
  metadata_options {
    http_endpoint = "disabled"
  }

  ebs_block_device {
    encrypted = true
  }
  tags = {
    yor_trace = "f762a879-df62-4671-85e5-773088f88fea"
  }
}

terraform {
  required_version = ">=1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}
