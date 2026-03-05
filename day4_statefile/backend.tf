terraform {
  backend "s3" {
    bucket = "mydemo3220"
    key    = "anil/terraform.tfstate"
    region = "ap-southeast-2"
    /*dynamodb_table = "terraform_lock"*/
  }
}
