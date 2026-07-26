# Terraform
## Terraform is a IAC(Infrastructure as Code) tool that helps us to automate full infrastructure 
<img width="701" height="340" alt="Screenshot 2026-06-30 002710" src="https://github.com/user-attachments/assets/dbaa9d3f-9a63-4274-b656-f3ef9a10b1aa" />


# Terraform vs Ansible
## Terraform is for provisioning(creating) infrastructure and Ansible is for configuring infrastructure

# Terraform vs CloudFormation
## Both are same but CloudFormation is like Terraform of AWS

# Installation of Terraform 
## [Installation](https://developer.hashicorp.com/terraform/install)

# Basic syntax
```yaml
block parameters {
  arguments
}
-------------------

block = resource block / Output block / Variable block
resource block = want to make any infrastructure(like ec2 instance), file, docker container then we use resource block

Output block = want to show any output through terraform then we use output block

Variable block = want to store some variables through terraform then we use variable block


## example:

<block>   <parameters>
resource aws_instance my_instance{
    // these are our arguments
    instance_type=......
    .......
    .......
}
```

# Terraform Workflow and Execution
## 1. First we create an environment for Terraform (terraform init)
## 2. Optional step to validate that tf file is correct or not (terraform validate)
## 3. For planning like a dry-run (terraform plan)
## 4. For applying our configuration (terrafrom apply)

<img width="577" height="376" alt="Screenshot 2026-07-01 150813" src="https://github.com/user-attachments/assets/e7d15b9f-5c00-4064-8bb3-d88bbb597ab7" />
<img width="562" height="310" alt="Screenshot 2026-07-01 150844" src="https://github.com/user-attachments/assets/b0f3b705-fcc1-4547-80b6-c42be94ea5c9" />


```yaml
resource local_file my_file{
    filename = "automate.txt"
    content = "this is file created through terraform"
}


## here resource = block
## local = provider(local is a provider that uses for creating file folder, etc in local like that only we have aws (as provider))
## local_file = resource_type
## my_file = reference name for this resource
```

## if we are creating terraform configuration for aws s3 bucket then for that we need to add provider for aws also as local provider comes by default so we have to run terraform  init once so that it will install required provider

## and another way we can install it by terraform configuration file(terraform.tf), here terraform is block without any parameters
```yaml
terraform {
    required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.52.0"
    }
  } 
}
```

## after this we have to run terraform init so it will install provider according to configuration file


## for creating service on aws we need to connect our aws account also with aws cli
[AWS cli installation](https://docs.awawss.amazon.com/cli/latest/userguide/getting-started-install.html)

## when creating service we can specify our region in another provider.tf file
```yaml
provider "aws" {
   region = "us-east-1"
}
```

# there is meta argument "count" with this we can create multiple ec2 instance or anything
## like in ec2 instance we can use:
```yaml
resource aws_instance my_instance {
    count = 2 # this is meta argument
    key_name = aws_key_pair.my_key.key_name
    security_groups = [aws_security_group.my_security_group.name]
    instance_type = var.ec2_instance_type
    ami = var.ec2_ami_id #ubuntu
    user_data = file("install_nginx.sh")
    root_block_device {
      volume_size = var.ec2_root_storage_size
      volume_type = "gp3"
    }

    tags = {
        Name = "terra-ec2-instance"
    }
}


and in output.tf
output "ec2_public_ip" {
    # if meta argument count is used then we have to specify value as for which instace by specifying index of array
   # value = aws_instance.my_instance.public_ip    (this we can use for single instance)
   value = aws_instance.my_instance[*].public_ip 
}
```

# there is another meta argument "for_each"
```yaml
for_each = tomap({
   key = "value
})

example:

for_each = tomap({
    automate-micro = "t2.micro",
    automate-medium = "t2.medium"
})

now we can use in instance type as each.value and in instance name as each.key

and in output.tf we have to use for loop
output "ec2_public_ip" {
    value = [
        for instance in aws_instance.my_instance : instance.public_ip
    ]
}
```


# Terraform state management
<img width="624" height="364" alt="Screenshot 2026-07-06 235846" src="https://github.com/user-attachments/assets/2cddf9ea-c71b-4e07-b648-07eb56f4f1fd" />


## Terraform manages state by maintaining one state file(terraform.tfstate) in this file all our output, resources are stored here 
## let suppose we stopped our instance from AWS so it is stopped there but in terraform state file it is showing running only so we need to refresh our terraform state file, terraform refresh is used although terraform apply first refreshes and then apply so generally that is used.

## commands:
## terrafrom state list: this shows all our state
## terraform state show <state-name-from-state-list>: this show particular state 
## terraform state rm <state-name>: if we dont want to maintain any state for that particular state

## if something exist on aws but not exist on terraform then we can import 
```yaml
terraform import aws_key_pair.my_key <key-name>

terraform import aws_key_pair.my_key terra-ec2-key
```



## if we want to import any ec2 instance or anything which exist on aws but not on terraform
```yaml
# we will add new resource for that

resource aws_instance "my_new_instance" {
    ami = "unknown"
    instance_type = "unknown"
}


then we can run this
terraform import aws_instance.my_new_instance <instance id from aws>

this command will search for this instance on aws and in resource block it will import all things
```

# Secure state management
<img width="727" height="377" alt="Screenshot 2026-07-09 001045" src="https://github.com/user-attachments/assets/060b0cf5-8b2a-44f9-9b71-0915b54a89ca" />

## problems:
## 1. we cant commit our state file directly as it contains various important data
## 2. If someone else is working and let say he changed the count to 3 in terraform but for my case it is 2 so as we cant commit we dont know that other person changed this from 2 to 3

## solution for this problem is to maintain a common file with state locking mechanism
## we will maintain one s3 bucket with dynamo db table, and in this at one time only one user can access the state file in s3 as lock is acquired and when its done then lock is released and other can access that file

## we will create a remote-infra in which we create s3 bucket and dynamodb and will use this remote infra in terraform.tf of our main files where we are creating resources and then we can remove our tfstate which are locally present as they are synced from s3 with lock

## now if two person try to change something then for the first one lock is acquired and it will not give access to the second one till this lock gets released

# Terraform workspaces and Environment Management
## important commands
## terraform workspace list
## terraform workspace new dev           (this will create new workspace)
## terraform workspace select default    (used to switch between different workspace)

# Modules
## this are reusable codes that we can get from Terraform documentation of modules, let say we want to make vpc using modules so we can use the code as template of modules/vpc one from documentation and we can change the values in that template to create vpc, so as in vpc if we want to create it then we need to create 4 to 5 more resources for that but with the help of modules we can easily reuse those templates and we have to just put values in that template code and our vpc is ready, then we can simply run terraform init and it will initialise our module and download module
## https://registry.terraform.io/modules/terraform-aws-modules/vpc/aws/latest

# Creating our own modules
# Project - Multi environment Infrastructure with terraform
## inside terraform-modules-app/infra-app folder we have defined template for ec2,s3 and dynamodb and outside this folder we have created main.tf in which we are using our own module by just passing the variable values that we are using in template and then after terraform init, our module will initialised and we can use this to create a infra with three different environment like dev,staging,production with this module.

