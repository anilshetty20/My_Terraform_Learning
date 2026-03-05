provider "aws" {
    region = "us-east-1"
}

variable "ami" {
    description = "This is AMI for the instance"
 }

 variable "instance_type" {
    description = "This is the instance type for the instance"
   
 }
resource "aws_instance" "myec2" {
  ami = var.ami
  instance_type = var.instance_type 
}