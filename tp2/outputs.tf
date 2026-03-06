output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web.id
}

output "instance_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.web.public_ip
}

output "ssh_command" {
  description = "SSH command to connect to the instance"
  value       = "ssh -i deployer-key.pem ec2-user@${aws_instance.web.public_ip}"
}

output "bucket_id" {
  description = "ID du bucket S3"
  value       = aws_s3_bucket.demo_bucket.id
}


output "object_url" {
  description = "URL publique de test-file.txt"
  value       = "https://${aws_s3_bucket.demo_bucket.bucket_regional_domain_name}/${aws_s3_object.demo_object.key}"
}


output "db_instance_id" {
  description = "ID de l'instance EC2 base de données"
  value       = aws_instance.database.id
}

output "db_instance_ip" {
  description = "IP publique de l'instance base de données"
  value       = aws_instance.database.public_ip
}