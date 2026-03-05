provider "aws" {
    region = "us-east-1"
}

variable "cidr" {
    default = "10.0.0.0/16"
}

resource "aws_key_pair" "mykey" {
  key_name = "my_provisioner_key"
  public_key = file("~/.ssh/id_rsa.pub")  #replace with the path to ur public key file
}

resource "aws_vpc" "myvpc" {
    cidr_block = var.cidr
}

resource "aws_subnet" "mysubnet" {
  vpc_id = aws_vpc.myvpc.id
  cidr_block = "10.0.0.0/24"
  availability_zone = "us-east-1a"
  map_public_ip_on_launch = true
}

resource "aws_internet_gateway" "myigw" {
    vpc_id = aws_vpc.myvpc.id
}

resource "aws_route_table" "myrt" {
    vpc_id = aws_vpc.myvpc.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.myigw.id

    }
  
}

resource "aws_route_table_association" "rt-to-sub" {
    subnet_id = aws_subnet.mysubnet.id
    route_table_id = aws_route_table.myrt.id
  
}

resource "aws_security_group" "mysg" {
    name = "my-sg"
    vpc_id = aws_vpc.myvpc.id

    ingress  {
        description = "SSH"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        description = "HTTP"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}

resource "aws_instance" "myec2" {
    ami = "ami-0b6c6ebed2801a5cb"
    instance_type = "t3.micro"
    key_name = aws_key_pair.mykey.key_name
    vpc_security_group_ids = [ aws_security_group.mysg.id ]
    subnet_id = aws_subnet.mysubnet.id

    connection {
      type = "ssh"
      user = "ubuntu"
      private_key = file("~/.ssh/id_rsa")
      host = self.public_ip
    }

# File provisoioner are used to copy the file from local to remote EC2 Instance
provisioner "file" {
    source = "app.py"
    destination ="/home/ubuntu/app.py"
}

# Remote provisioner are used to exectue thew commands on the EC2 instance 
provisioner "remote-exec" {
  inline = [
    "echo 'Hello from remote instance'",
    "sudo apt update -y",
    "sudo apt install -y python3-pip python3-venv",
    "cd /home/ubuntu",
    "python3 -m venv venv",
    "source venv/bin/activate",
    "venv/bin/pip install flask",
    "venv/bin/python app.py &"
  ]
}
}

