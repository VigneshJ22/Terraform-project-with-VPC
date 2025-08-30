apt-get update-y
apt-get install -y apache2

INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)

apt install -y awscli
cat <<EOF >/var/www/html/index.html
<html>
<head><title> My Website</title></head>
<body>
<h1> Hellow boys i am back now</h1?
</body>
</html>
EOF

systemctl start apache2
systemctl enable apache2

