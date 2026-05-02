resource "aws_instance" "web_app" {
  ami           = "ami-0c7217cdde317cfec"
  instance_type = "t3.micro"
  subnet_id     = var.public_subnet_id 
  
  tags = {
    Name = "Laravel-Web-Server"
  }
  provisioner "local-exec" {
    command = <<EOT
      sleep 30;
      ansible-playbook -i "${self.public_ip}," --private-key "${var.ssh_key_path}" ../ansible/playbooks/setup_laravel.yml
    EOT
  }
}

resource "aws_instance" "bastion" {
  ami           = "ami-0c7217cdde317cfec" 
  instance_type = "t3.micro"
  subnet_id     = var.public_subnet_id
  
  vpc_security_group_ids = [var.bastion_sg_id]

  tags = {
    Name = "Bastion-Host-Jumpbox"
  }
}