# ═══════════════════════════════════════════════════
# TERRAFORM VOLONTAIREMENT VULNÉRABLE — LAB SÉANCE 4
# Les étudiants doivent trouver toutes les failles
# et proposer les corrections
# ═══════════════════════════════════════════════════

provider "aws" {
  region = "eu-west-3"
}

# 1. S3 Bucket — manque encryption, versioning, public access block
resource "aws_s3_bucket" "data" {
  bucket = "company-sensitive-data-lab"
}

# 2. Security Group — SSH et RDP ouverts au monde
resource "aws_security_group" "web" {
  name = "web-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 3. EC2 — IMDSv1 activé, pas de chiffrement EBS
resource "aws_instance" "web" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t3.micro"

  vpc_security_group_ids = [aws_security_group.web.id]

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "optional"  # IMDSv1 = vulnérable SSRF
  }
}

# 4. RDS — public, pas chiffré, pas de backup
resource "aws_db_instance" "main" {
  allocated_storage   = 20
  engine              = "mysql"
  engine_version      = "8.0"
  instance_class      = "db.t3.micro"
  db_name             = "appdb"
  username            = "admin"
  password            = "SuperSecret123!"  # Mot de passe en clair !
  publicly_accessible = true
  skip_final_snapshot = true
}

# 5. IAM Policy — admin access
resource "aws_iam_policy" "developer" {
  name = "DeveloperPolicy"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = "*"
      Resource = "*"
    }]
  })
}

# 6. CloudWatch — pas de chiffrement, pas de rétention
resource "aws_cloudwatch_log_group" "app" {
  name = "/app/logs"
}
