resource "aws_instance" "Project_NGINX_server" {
  ami           = "ami-00ca570c1b6d79f36"
  instance_type = "t3.nano"
  subnet_id = aws_subnet.public_subnet_1.id
  vpc_security_group_ids = [aws_security_group.nginx_sg.id]
  associate_public_ip_address = true

 user_data = <<-EOF
        #!/bin/bash
        sudo yum install nginx -y
        sudo systemctl start nginx
        EOF

  tags = {
    Name = "Project_NGINX_server"
    Owner_name = "JAYESH_REWATKAR"
  }
}
