provider "aws"{
    region="us-east-1"
}
resource "aws_instance" "ec2"{
    ami = data.aws_ami.amzlinux.id
    instance_type="t3.micro"
    key_name = "files"
vpc_security_group_ids = [aws_security_group.sc1.id] 

 provisioner "file" {

    source      = "index.html"
    destination = "/tmp/index.html"

    connection {
      type        = "ssh"
      user        = "ec2-user"
      private_key = file("C:/Users/user/Desktop/files.pem")
      host        = self.public_ip
}
 }
}