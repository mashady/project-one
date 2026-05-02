variable "public_subnet_id" {
  description = "The ID of the public subnet to deploy the EC2 instance"
  type        = string
}

variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "bastion_sg_id" {
  description = "The ID of the security group for the bastion host"
  type        = string
  
}

variable "ssh_key_path" {
  description = "Path to the SSH private key used for Ansible provisioning"
  type        = string
}