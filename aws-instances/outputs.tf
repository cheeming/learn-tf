output "jp_instance_id" {
  description = "ID of the EC2 instance"
  value       = module.shadowsock_tokyo.instance_id
}

output "jp_instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = module.shadowsock_tokyo.instance_public_ip
}

output "tokyo_instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = module.shadowsock_tokyo.instance_public_ip
}

output "us_instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = module.shadowsock_us.instance_public_ip
}

output "us2_instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = module.shadowsock_us2.instance_public_ip
}

output "aus_instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = module.shadowsock_aus.instance_public_ip
}
