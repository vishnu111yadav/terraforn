output "hosted_zone_id" {
  value = aws_s3_bucket.vishal.hosted_zone_id
}

output "ip" {
  value = aws_instance.vishal_terrraform.public_ip
}