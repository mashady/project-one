module "vpc" {
  source = "./modules/vpc"
}
module "ec2" {
  source           = "./modules/ec2"
  vpc_id           = module.vpc.vpc_id
  public_subnet_id = module.vpc.public_subnet_id
  bastion_sg_id    = aws_security_group.bastion_sg.id
  ssh_key_path     = var.ssh_key_path
}