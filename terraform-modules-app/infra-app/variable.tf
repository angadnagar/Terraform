variable "env" {
   description = "This is environment for my infra"
   type = string
}

variable "aws_bucket_name" {
   description = "This is my aws bucket name for infra app"
   type = string
}

variable "aws_instance_count" {
   description = "This is count of instance for infra-app"
   type = number
}

variable "aws_instance_type" {
   description = "This is type of aws instance"
   type = string
}

variable "ec2_ami_id" {
   description = "This is instance ami id for infra app"
   type = string
}

variable "hash_key" {
   description = "This is hash key for dynamodb for infra app"
   type = string
}