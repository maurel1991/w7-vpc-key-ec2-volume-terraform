output "Public_ip_adress" {
    value = aws_instance.ec2.public_ip
}
output "vpc_id" {
  value = aws_vpc.my-vpc.id
}