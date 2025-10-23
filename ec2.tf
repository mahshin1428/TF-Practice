#key pair gen

resource "aws_key_pair" "deployer" {
  key_name = "tws-tera-key"
  public_key = file("./terra_key.pub")
}

#vpc gen
#default vpc
resource "aws_default_vpc" "default" {
  
}

#Security Group
resource "aws_security_group" "test-By-mahshin" {
  name = "allow porsts"
  description = " this seccurity group is to open ports for EC2 instance"
  vpc_id = aws_default_vpc.default.id #interpolation
  

  #incoming traffic
  ingress {
    description = "this is for ssh"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  #outgoing traffic
  egress {
    description = "this is for outgoing traffic"
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
#interpolation means-->we can use any resource internally using resource name and reffernce name


resource "aws_instance" "my-instance" {
  ami = var.ami_id
  instance_type = "t2.micro"
  key_name = aws_key_pair.deployer.key_name
  security_groups = [aws_security_group.test-By-mahshin.name]
  tags = {
    Name =  "terra-automate"
  }
}