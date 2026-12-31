variable "ami_id" {
  default     = "ami-0055977a6e828a4f4"
  description = "RHEL 9 image" # optional 
  type        = string
}

variable "instance_type" {
  default = "t3.micro"
  type    = string
}

variable "ec2_tags" {
  type = map(any)
  default = {
    Name        = "variables-demo"
    Project     = "Roboshop"
    Terraform   = "true"
    Environment = "dev"
  }
}

variable "sg_name" {
  default = "allow_all_terraform"
  type    = string

}

variable "sg_description" {
  default = "Allow TLS inbound traffic and all outbound traffic"
}

variable "sg_from_port" {
  default = 0
  type    = number
}

variable "sg_to_port" {
  default = 0
  type    = number
}


variable "cidr_blocks" {
  default = ["0.0.0.0/0"]
  type    = list(any)
}

variable "sg_tags" {
  type = map(any)
  default = {
    Name = "allow_tls_terraform"
  }
}


