provider "aws" {
    region = "us-east-1"
}

module "ec2_instance" {
    source = "./modules/ec2_instance"
    ami_value = "ami-0f3caa1cf4417e51b"
    instance_type_value = "t3.micro"

}
module "s3_bucket" {
    source = "./modules/s3_bucket"
    s3_bucket_name = "anil-day3-bucket-6615"
  
}
output "public_ip" {
    value = module.ec2_instance.public_ip
}

output "bucket_name" {
    value = module.s3_bucket.bucket_name
}