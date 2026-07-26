resource aws_s3_bucket my_bucket {
    bucket = "${var.env}-${var.aws_bucket_name}"

    tags = {
      Name = "${var.env}-${var.aws_bucket_name}"
      Environment = var.env
    }
}