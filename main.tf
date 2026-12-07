# Get Default VPC
data "aws_vpc" "default" {
  default = true
}

# Get Latest Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["137112412989"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-6.1-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

# Security Group for Traditional DevOps Server
resource "aws_security_group" "devops_sg" {
  name        = "traditional-devops-sg"
  description = "Security group for Traditional DevOps Server"
  vpc_id      = data.aws_vpc.default.id

  # SSH Access from Personal IP (PuTTY)
  ingress {
    description = "SSH Access from Personal IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["100.26.48.188/32"]
  }

  # SSH Access through EC2 Instance Connect
  ingress {
    description     = "SSH Access through EC2 Instance Connect"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list_ids = ["pl-0e4bcff02b13bef1e"]
  }

  # Jenkins Access
  ingress {
    description = "Jenkins Access"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["100.26.48.188/32"]
  }

  # Application Access
  ingress {
    description = "Application Access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow Outbound Traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Traditional-DevOps-SG"
  }
}

# Create Traditional DevOps EC2 Server
resource "aws_instance" "devops_server" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.devops_sg.id]

  # Initial Server Configuration
  user_data = file("${path.module}/userdata.sh")

  # Root EBS Volume
  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  tags = {
    Name = var.instance_name
  }
}
