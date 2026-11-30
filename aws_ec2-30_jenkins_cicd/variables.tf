variable "ami" {
  type        = string
  default     = "ami-0aacbf72109c53c0c"
  description = "ami id of instance"
}

variable "instance_type" {
  type        = string
  default     = "t3.small"
  description = "ami id of instance"
}

variable "ec2_tags" {
  type = map(any)
  default = {
    Name        = "roboshop"
    environment = "dev"
  }
}

variable "my_ip" {
  type        = string
  description = "My public IP address in CIDR format"
}

variable "key_name" {
  type        = string
  description = "Existing AWS EC2 key pair name"
}

