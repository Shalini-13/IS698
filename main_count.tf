# Part 1: Create multiple EC2 instances using count
resource "aws_instance" "web" {
  count = 3

  ami                         = data.aws_ami.al2023.id
  instance_type               = "t2.micro"
  subnet_id                   = aws_subnet.public_a.id
  vpc_security_group_ids      = [aws_security_group.ssh_only.id]
  associate_public_ip_address = true

  tags = {
    Name = "Terraform-Instance-${count.index}"
  }
}
