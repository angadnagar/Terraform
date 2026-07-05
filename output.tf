
# output for count
# output "ec2_public_ip" {
#     # if meta argument count is used then we have to specify value as for which instace by specifying index of array
#    # value = aws_instance.my_instance.public_ip    (this we can use for single instance)
#    value = aws_instance.my_instance[*].public_ip 
# }

# output "ec2_public_dns" {
#     value = aws_instance.my_instance[*].public_dns
# }


# output for for_each
output "ec2_public_ip" {
    value = [
        for instance in aws_instance.my_instance : instance.public_ip
    ]
}

output "ec2_public_dns" {
    value = [
        for instance in aws_instance.my_instance : instance.public_dns
    ]
}