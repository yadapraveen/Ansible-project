resource "aws_instance" "master" {
  ami           = var.ami
  instance_type = "t3.micro"
  key_name      = var.key_name

  subnet_id              = aws_subnet.main.id
  vpc_security_group_ids = [aws_security_group.sg.id]

  tags = {
    Name = "ansible-master"
  }
}

resource "aws_instance" "app" {
  count         = 2
  ami           = var.ami
  instance_type = "t3.micro"
  key_name      = var.key_name

  subnet_id              = aws_subnet.main.id
  vpc_security_group_ids = [aws_security_group.sg.id]

  tags = {
    Name = "app-${count.index}"
  }


