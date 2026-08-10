output "web_server_public_ip" {
  description = "Public IP address of the deployed web server"
  value       = aws_instance.web_server.public_ip
}

output "website_url" {
  description = "Direct HTTP access URL for verification"
  value       = "http://${aws_instance.web_server.public_ip}"
}