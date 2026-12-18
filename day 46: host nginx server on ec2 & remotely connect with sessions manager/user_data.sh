#!/bin/bash

# Install nginx
yum install -y nginx

systemctl start nginx # Start nginx web server
systemctl enable nginx # Configure nginx to auto-run when the Operating System starts

# Create a simple index.html file
echo "<html>
<head>
    <title>HOST YOUR FIRST NGINX SERVER</title>
</head>
<body>
    <h1>Hello Cloud Learners!</h1>
</body>
</html>" > /usr/share/nginx/html/index.html

# Restart nginx to load the new index.html
systemctl restart nginx
