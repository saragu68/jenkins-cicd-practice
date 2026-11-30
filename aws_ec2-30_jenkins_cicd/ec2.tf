resource "aws_instance" "myTestInstance_Jenkins" {
  ami                         = var.ami
  instance_type               = var.instance_type
  vpc_security_group_ids      = [aws_security_group.web21_Jenkins.id]
  key_name                    = var.key_name
  associate_public_ip_address = true
  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }
  tags = var.ec2_tags
}



resource "aws_security_group" "web21_Jenkins" {
  name        = "web21_Jenkins"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }
  ingress {
    description = "Jenkins access"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "roboshop-web"
  }
}

resource "aws_route_table" "jenkins_public" {
  vpc_id = "vpc-0a47ee4760ab5d073"

  tags = {
    Name = "jenkins-public-rt"
  }
}

resource "aws_route" "jenkins_internet" {
  route_table_id         = aws_route_table.jenkins_public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = "igw-0ab4251b50f6a4adf"
}

resource "aws_route_table_association" "jenkins" {
  subnet_id      = "subnet-0cc9fdeb6fbf39293"
  route_table_id = aws_route_table.jenkins_public.id
}