output "server_ip" {
  description = "The public IP address of the web server"
  value       = module.ec2.web_public_ip
}