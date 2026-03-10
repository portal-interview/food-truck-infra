resource "aws_db_subnet_group" "main" {
  name       = "${var.environment}-flavortown-db"
  subnet_ids = var.subnet_ids
}

resource "aws_db_instance" "main" {
  identifier     = "${var.environment}-flavortown"
  engine         = "postgres"
  engine_version = "16.1"
  instance_class = "db.t3.medium"

  allocated_storage     = 20
  max_allocated_storage = 100

  db_name  = "flavortown"
  username = "flavortown_admin"

  db_subnet_group_name = aws_db_subnet_group.main.name
  vpc_security_group_ids = [] # configured separately

  skip_final_snapshot = var.environment != "production"
}

output "endpoint" {
  value = aws_db_instance.main.endpoint
}
