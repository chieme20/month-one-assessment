
#!/bin/bash
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)
echo "<h1>Success! This is TechCorp Web Server: $INSTANCE_ID</h1>" > /var/www/html/index.html