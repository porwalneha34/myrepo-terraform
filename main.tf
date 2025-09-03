resource "aws_instance" "myec2" {
  ami           = "ami-021a584b49225376d"
  instance_type = var.env == "Dev" ? "t2.micro" : "t3.mini"
  count         = 2
  tags = var.tag
 // security_groups = [aws_security_group.example.name]
}

data "aws_region" "current" {}

output "region_in_use" {
  value = data.aws_region.current.region
}

variable "env" {

  default = "Dev"

}
variable "tag" {
  type = map
  default = {
    Name = "Terraform"
  //  creationDate = formatdate("DD MMM YYYY hh:mm ZZZ", timestamp())
  }
}

locals {
  tags = {
    Name = "Terraform" //${count.index}"
    creationDate = formatdate("DD MMM YYYY hh:mm ZZZ", timestamp())
  }
}
output "val" {
  value =     aws_instance.myec2[*].id 
  
}

output "ar" {
  value = aws_instance.myec2[*].arn
  
}
output "zip" {

value = zipmap(aws_instance.myec2[*].id, aws_instance.myec2[*].arn)
  
}