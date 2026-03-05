provider "aws" {
  region = "us-east-1"
}

provider "vault" {
  address = "http://34.207.176.25:8200"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"

    parameters = {
      role_id = "bc037d3b-6378-1697-cca8-d92b9550a691"
      secret_id = "8fb035c8-5f11-aed4-e99a-40191e48f59d"
    }
  }
}

data "vault_kv_secret_v2" "example" {
  mount = "kv" // change it according to your mount
  name  = "secret" // change it according to your secret
}

resource "aws_instance" "name" {
    ami = "ami-0b6c6ebed2801a5cb"
    instance_type = "t3.micro"
    tags = {
      Secret = data.vault_kv_secret_v2.example.data["username"]
    }
}
