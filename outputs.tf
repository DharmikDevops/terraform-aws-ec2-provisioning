# EC2 Instance ID
output "instance_id" {
  description = "ID of the DevOps EC2 instance"
  value       = aws_instance.devops_server.id
}

# EC2 Public IP
output "public_ip" {
  description = "Public IP address of the DevOps server"
  value       = aws_instance.devops_server.public_ip
}

# EC2 Public DNS
output "public_dns" {
  description = "Public DNS of the DevOps server"
  value       = aws_instance.devops_server.public_dns
}

# Jenkins URL
output "jenkins_url" {
  description = "Jenkins Web Interface URL"
  value       = "http://${aws_instance.devops_server.public_dns}:8080"
}

# Application URL
output "application_url" {
  description = "Deployed Application URL"
  value       = "http://${aws_instance.devops_server.public_dns}"
}
