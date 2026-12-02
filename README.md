# lab7terraform

Лабораторна робота №7 з дисципліни «Розгортання інформаційно-комунікаційних систем».

**Тема:** розгортання віртуальної машини в AWS вручну та за допомогою Terraform.

**Автор:** Боцко Іван Віталійович, група ІК-41.

## Що робить цей проєкт

Файл `main.tf` описує інфраструктуру як код і автоматично створює в AWS одну віртуальну машину EC2:

| Параметр | Значення |
|---|---|
| Провайдер | `hashicorp/aws` (версія `~> 5.0`) |
| Регіон | `eu-north-1` (Стокгольм) |
| Образ (AMI) | остання Ubuntu 24.04 від Canonical, знаходиться автоматично через `data "aws_ami"` |
| Тип інстансу | `t3.micro` (змінна `instance_type`) |
| Ім'я машини (тег `Name`) | `Terraform-Lab7-VM` |
| Вихідне значення | `instance_public_ip` — публічна IP-адреса машини |

## Структура

```
.
├── main.tf      # провайдер, data source, змінна, ресурс aws_instance, output
└── README.md    # цей файл
```

## Вимоги

- Обліковий запис AWS і IAM-користувач із ключем доступу (Access Key).
- Встановлений [Terraform](https://developer.hashicorp.com/terraform/install) (перевірено на v1.17.2).

## Налаштування ключів

У `main.tf` у блоці `provider "aws"` замість заглушок `ВАШ_ACCESS_KEY` і `ВАШ_SECRET_KEY` підставте свої ключі.

> **Увага:** не завантажуйте справжні ключі в GitHub. У репозиторії залишено лише заглушки.
> Безпечніший варіант — передати ключі через змінні середовища й прибрати рядки `access_key` та `secret_key` з `main.tf`:
>
> ```bash
> export AWS_ACCESS_KEY_ID="..."
> export AWS_SECRET_ACCESS_KEY="..."
> ```

## Запуск

```bash
terraform init      # завантаження провайдера aws
terraform plan      # перегляд змін (Plan: 1 to add)
terraform apply     # створення віртуальної машини (підтвердити: yes)
```

Після `apply` Terraform виведе публічну IP-адресу машини:

```
Apply complete! Resources: 1 added, 0 changed, 0 destroyed.

Outputs:

instance_public_ip = "13.49.68.181"
```

Створену машину також видно в консолі AWS (EC2 → Instances) під ім'ям `Terraform-Lab7-VM`.

## Видалення ресурсів

Щоб не витрачати кошти в хмарі, після перевірки видаліть інфраструктуру:

```bash
terraform destroy   # підтвердити: yes
```

Результат: `Destroy complete! Resources: 1 destroyed.`

## Ручна частина роботи

Перед використанням Terraform таку саму машину (`lab7-manual-vm`, `t3.micro`) було створено вручну через консоль AWS. Підключення виконано по SSH за допомогою ключа `lab7-key.pem`, на машині встановлено Docker і запущено контейнер `nginx`:

```bash
sudo apt update && sudo apt install -y docker.io
sudo systemctl enable --now docker
sudo docker run -d --name my-web -p 80:80 nginx
```

Сторінку «Welcome to nginx!» було відкрито в браузері за публічною IP-адресою машини.
