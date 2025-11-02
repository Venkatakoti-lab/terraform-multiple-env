resource "aws_instance" "jenny" {
  count                  = length(var.instances)
  ami                    = data.aws_ami.expense.id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  tags = merge(
    var.common_tags,
    {
      Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
    }
  )
}
resource "aws_security_group" "allow_ssh" {
  name        = "ssh"
  description = "allowing ports 8080,80,22,3306"
  #dynamic "ingress" ante Terraform ki chepthunnam:Every iteration lo oka ingress block create cheyyi"Aa block lo inside values ni .value tho access chestam.
  dynamic "ingress" {
    for_each = var.ingress_ports
    content {
      from_port   = ingress.value["from_port"]
      to_port     = ingress.value["to_port"]
      protocol    = ingress.value["protocol"]
      cidr_blocks = ingress.value["cidr_blocks"]
    }
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}