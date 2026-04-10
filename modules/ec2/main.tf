resource "aws_instance" "server" {
  ami           = "ami-048f4445314bcaa09"
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  key_name = "my-key"

  vpc_security_group_ids = [var.sg_id]

  associate_public_ip_address = var.is_public

  tags = {
    Name = var.name
  }

  user_data = <<-EOF
              #!/bin/bash
              yum install -y nginx php
              systemctl start nginx
              systemctl enable nginx
              EOF
}