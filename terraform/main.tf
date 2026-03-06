terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_instance" "devops_server" {
  ami           = "ami-018bef78e20688ef5"
  instance_type = "t3.micro"
  key_name      = "my-key"
  tags = {
    Name = "DevOps-Lab-Server"
  }
}