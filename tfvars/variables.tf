variable "project" {
  default = "expense"
}
variable "environment" {

}
variable "instances" {
  default = ["mysql", "backend", "frontend"]
}
variable "common_tags" {
  default = {
    Project   = "expense"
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
variable "zone_id" {
  default = "Z02988173SZ8V260ALMBR"
}
variable "domain_name" {
  default = "kanakam.shop"
}