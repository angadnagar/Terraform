terraform {
    required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.52.0"
    }
  } 

  # for secure state management
  backend "s3" {
    bucket = "remote-backend-tf-bucket-123"
    key = "terraform.tfstate"
    region = "us-east-1"
    dynamodb_table = "remote-dyanamodb"
  }
}