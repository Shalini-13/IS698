

resource "aws_instance" "web2_each" {
  for_each = var.instances

  ami                         = data.aws_ami.al2023.id
  instance_type               = each.value
  subnet_id                   = aws_subnet.public_a.id
  vpc_security_group_ids      = [aws_security_group.ssh_only.id]
  associate_public_ip_address = true

  tags = {
    Name = each.key
  }
}
