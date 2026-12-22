terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}

provider "aws" {
  # Configuration options
}

resource "aws_instance" "aws_sonarcube_win_user2" {
  instance_type          = "t3.medium"
  ami                    = "ami-0800008c5fef0f4e7"
  key_name               = aws_key_pair.aws_sonarcube_win_user2_key_pair.id
  vpc_security_group_ids = [aws_security_group.windows_sg.id]
  iam_instance_profile = aws_iam_instance_profile.alok_iam_role_instance_profile.name
  

  tags = {
    Name = "aws_sonarcube_win_user2"
  }
}

#Default VPC
data "aws_vpc" "default" {
  default = true
}

resource "tls_private_key" "pk" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "aws_sonarcube_win_user2_key_pair" {
  key_name   = "deployer-key"
  public_key = tls_private_key.pk.public_key_openssh


}

resource "local_sensitive_file" "windows_private_key" {
  content = tls_private_key.pk.private_key_pem
  filename = "${path.module}/windows-new-key.pem"
}

resource "aws_security_group" "windows_sg" {
  name        = "windows-sg"
  description = "Allow HTTP, HTTPS and SSM/Fleet Manager"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "RDP"
    from_port = 3389
    to_port = 3389
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  
  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_iam_role" "alok_iam_role" {
  name = "alok_iam_role"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })

  tags = {
    tag-key = "alok_iam_role"
  }
}

resource "aws_iam_instance_profile" "alok_iam_role_instance_profile" {
  name = "alok_iam_role_instance_profile"
  role = aws_iam_role.alok_iam_role.name
}


