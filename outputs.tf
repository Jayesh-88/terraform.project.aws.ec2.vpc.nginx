output "instance_public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = aws_instance.Project_NGINX_server.public_ip
}

output "instance_url" {
  description = "URL to access the NGINX server"
  value       = "http://${aws_instance.Project_NGINX_server.public_ip}"
}