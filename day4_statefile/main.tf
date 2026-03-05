provider "aws" {
    region = "us-east-1"
  
}
resource "aws_instance" "my_ec2" {
    ami = "ami-0f3caa1cf4417e51b"
    instance_type = "t3.micro"
}
resource "aws_dynamodb_table" "terraform_lock" {
  name         = "terraform_lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}