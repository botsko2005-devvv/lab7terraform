# 1. Вказуємо необхідний провайдер
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# 2. Налаштовуємо підключення до AWS
provider "aws" {
  region     = "eu-north-1" # Переконайтеся, що це той самий регіон, де ви дивитесь консоль
  access_key = "ВАШ_ACCESS_KEY"
  secret_key = "ВАШ_SECRET_KEY"
}

# 3. Динамічно знаходимо актуальний образ Ubuntu 24.04 для обраного регіону
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Офіційний ID Canonical (розробника Ubuntu)

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

# 4. Змінна для типу інстансу (як вимагає методичка)
variable "instance_type" {
  description = "Тип віртуальної машини EC2"
  type        = string
  default     = "t3.micro"
}

# 5. Опис самої віртуальної машини (Ресурс)
resource "aws_instance" "web_vm" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  tags = {
    Name = "Terraform-Lab7-VM"
  }
}

# 6. Виведення публічної IP-адреси після створення
output "instance_public_ip" {
  description = "Публічна IP-адреса створеної VM"
  value       = aws_instance.web_vm.public_ip
}
