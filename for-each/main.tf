
provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "my_ec2" {
  for_each = toset(["web", "app", "db"])

  ami           = "YOUR_AMI_ID"
  instance_type = "t3.micro"

  tags = {
    Name = each.key
  }
}
