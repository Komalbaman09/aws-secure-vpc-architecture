#!/bin/bash

# Update packages

yum update -y

# Install Apache

yum install httpd -y

# Start Apache

systemctl start httpd

# Enable Apache on boot

systemctl enable httpd

# Create sample webpage

cat <<EOF > /var/www/html/index.html

<!DOCTYPE html>

<html>
<head>
    <title>AWS Secure VPC Architecture</title>
</head>
<body>
    <h1>AWS Secure VPC Architecture Project</h1>
    <p>Deployed by Komal Baman</p>
    <p>Apache Web Server is running successfully.</p>
</body>
</html>
EOF
