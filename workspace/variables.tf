variable "instance_names" {
  default = ["mysql", "backend", "frontend"]
}
variable "common_tags" {
  default = {
    Project   = "expense"
    Purpose   = "terraform-practice"
    Terraform = true
  }
}
variable "ingress_ports" {
  default = [
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },
    {
      from_port   = 8080
      to_port     = 8080
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },
    {
      from_port   = 3306
      to_port     = 3306
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}
variable "domain_name" {
  default = "kanakam.shop"
}