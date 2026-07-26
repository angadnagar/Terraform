module "dev-infra" {
    source = "./infra-app"
    env = "dev"
    aws_bucket_name = "infra-app-angad-bucket"
    aws_instance_count = 1
    aws_instance_type = "t2.micro"
    ec2_ami_id = "ami-01edba92f9036f76e" #amazon linux
    hash_key = "Studentid"

}

module "prd-infra" {
    source = "./infra-app"
    env = "prd"
    aws_bucket_name = "infra-app-angad-bucket"
    aws_instance_count = 2
    aws_instance_type = "t2.medium"
    ec2_ami_id = "ami-01edba92f9036f76e" #amazon linux
    hash_key = "Studentid"

}

module "stg-infra" {
    source = "./infra-app"
    env = "stg"
    aws_bucket_name = "infra-app-angad-bucket"
    aws_instance_count = 1
    aws_instance_type = "t2.small"
    ec2_ami_id = "ami-01edba92f9036f76e" #amazon linux
    hash_key = "Studentid"

}