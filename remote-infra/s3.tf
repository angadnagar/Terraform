resource "aws_s3_bucket" "remote-backend" {
  bucket = "remote-backend-tf-bucket-123"

  tags = {
    Name        = "remote-backend-tf-bucket-123"
  }
}