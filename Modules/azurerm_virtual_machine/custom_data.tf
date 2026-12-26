locals {
  custom_data = <<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install nginx -y
    systemctl enable nginx
    systemctl start nginx
    echo "<h1>Welcome to Nginx Server</h1>" > /var/www/html/index.html
  EOF
}