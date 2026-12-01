variable "environment" { type = string }
variable "size" { type = string }
variable "ami" { type = string }
variable "subnet" { type = string }
variable "cidr" { type = string }
data "aws_subnet" "selected" { id = var.subnet }
resource "aws_security_group" "service" {
  name_prefix = "app-${var.environment}-"
  vpc_id      = data.aws_subnet.selected.vpc_id
  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = [var.cidr]
  }
}
resource "aws_instance" "service" {
  ami                         = var.ami
  instance_type               = var.size
  subnet_id                   = var.subnet
  associate_public_ip_address = false
  vpc_security_group_ids      = [aws_security_group.service.id]
  metadata_options { http_tokens = "required" }
  root_block_device { encrypted = true }
  tags = { Environment = var.environment }
}
output "private_ip" { value = aws_instance.service.private_ip }
