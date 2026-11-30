output "public_ip" {
  value = aws_instance.myTestInstance_Jenkins.public_ip
}

output "jenkins_url" {
  value = "http://${aws_instance.myTestInstance_Jenkins.public_ip}:8080"
}