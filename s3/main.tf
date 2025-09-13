terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "ap-south-1"
  access_key = var.access_key
  secret_key = var.secret_key
}

resource "aws_s3_bucket" "vishal" {
  bucket = "tutedude-vishal" # Change this to a globally unique name
  acl    = "private"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}

resource "aws_instance" "vishal_terrraform" {
  ami           = "ami-02d26659fd82cf299" # Amazon ubuntu (HVM), SSD Volume Type
  instance_type = "t2.micro"

  tags = {
    num = var.num_var
  }
  key_name = "personalizedlearningapp"
}
