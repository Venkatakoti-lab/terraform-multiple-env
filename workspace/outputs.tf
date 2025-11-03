output "ami_info" {
  value = data.aws_ami.expense.id
}
# output "ec2_info" {
#   value = aws_instance.web
# }