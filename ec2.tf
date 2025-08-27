# ec2 instance code

resource "aws_instance" "ec2" {
  ami                    = "ami-045269a1f5c90a6a0"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public1.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name               = aws_key_pair.instance_key.key_name
  user_data              = file("setup.sh")
  tags = {
    Name = "utc-project-server"
    env  = "dev"
  }
}

# EBS volume

resource "aws_ebs_volume" "EBS" {
  availability_zone = aws_instance.ec2.availability_zone
  size              = 20
  tags = {
    Name = "Extra-volume"
  }
}

resource "aws_volume_attachment" "ebs_attachement" {
  instance_id = aws_instance.ec2.id
  volume_id   = aws_ebs_volume.EBS.id
  device_name = "/dev/sdb"
}