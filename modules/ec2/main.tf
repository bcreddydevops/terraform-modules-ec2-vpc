resource "aws_instance" "web" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]

  user_data = <<-EOF
              #!/bin/bash
              dnf install nginx -y
              systemctl start nginx
              systemctl enable nginx

              cat > /usr/share/nginx/html/index.html <<HTML
              <html>
              <body style="font-family: Arial; text-align:center; margin-top:100px;">
              <h1>Welcome to ${var.project}-${var.environment}</h1>
              <h2>Terraform Module Demo</h2>
              </body>
              </html>
              HTML
              EOF

  tags = {
    Name = "${var.project}-${var.environment}-web"
  }
}