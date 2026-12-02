resource "aws_security_group" "sc1" {
    name = "sc1_1"
    description = "create"
ingress {
    description = "allow"
    from_port ="22"
    to_port ="22"
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
}    
egress{
    description = "allow"
    from_port = "0"
    to_port = "0"
    protocol="0"
    cidr_blocks = ["0.0.0.0/0"]
    }
}
