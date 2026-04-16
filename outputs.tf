output "master_ip" {
  value = aws_instance.master.public_ip
}

output "app_ips" {
  value = aws_instance.app[*].public_ip
}