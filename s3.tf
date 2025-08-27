resource "aws_s3_bucket" "example" {
  bucket = "ola.jamafrik.store"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}