terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "demo" {
  bucket_prefix = "jenkins-terraform-demo-"

  tags = {
    Name        = "Jenkins-Terraform-Demo"
    Environment = "Testing"
  }
}

output "bucket_name" {
  value = aws_s3_bucket.demo.id
}
