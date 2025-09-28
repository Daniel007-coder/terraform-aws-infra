provider "aws" {
  region = "us-east-1" # Change if needed
}

# Security Group for Web Instance
resource "aws_security_group" "web_sg" {
  name        = "web-sg"
  description = "Security group for web instance"
  vpc_id      = "vpc-0de95d821f29c2d2c" # Change to your VPC ID

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # SSH access (change for more security)
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # HTTP access
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"] # Allow all outbound traffic
  }

  tags = {
    Name = "web-sg"
  }
}

# EC2 Instance
resource "aws_instance" "web" {
  ami           = "ami-0c02fb55956c7d316" # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  security_groups = [aws_security_group.web_sg.name]

  tags = {
    Name = "TerraformTestInstance"
  }
}

# Random ID for Bucket Naming
resource "random_id" "bucket_id" {
  byte_length = 4
}

# S3 Bucket
resource "aws_s3_bucket" "demo_bucket" {
  bucket = "terraform-demo-bucket-${random_id.bucket_id.hex}"

  tags = {
    Name        = "TerraformDemoBucket"
    Environment = "Dev"
  }
}
