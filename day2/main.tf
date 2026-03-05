provider "aws" {
    alias = "a"
    region = "us-east-1"
}
provider "aws" {
    alias = "b"
    region = "us-east-2"
}
resource "aws_instance" "demo1" {
    ami = "ami-0b6c6ebed2801a5cb"
    instance_type = "t3.micro"
    provider = "aws.a"
}
resource "aws_instance" "demo2" {
    ami = "ami-06e3c045d79fd65d9"
    instance_type = "t3.micro"
    provider = "aws.b"
}