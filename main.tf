terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "random_id" "suffix" {
  byte_length = 4
}

# Bucket S3 pour le site web
resource "aws_s3_bucket" "website" {
  bucket = "site-cicd-${random_id.suffix.hex}"
  tags = {
    Name        = "CI/CD Demo"
    Environment = "Dev"
    ManagedBy   = "Terraform"
  }
}

# Activer l'hébergement de site web
resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.website.id
  index_document {
    suffix = "index.html"
  }
}

# Politique d'accès public
resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.website.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# Politique pour rendre le bucket public
resource "aws_s3_bucket_policy" "public_read" {
  bucket = aws_s3_bucket.website.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.website.arn}/*"
      }
    ]
  })
  depends_on = [aws_s3_bucket_public_access_block.public_access]
}

# Fichier HTML
resource "aws_s3_object" "index" {
  bucket = aws_s3_bucket.website.id
  key    = "index.html"
  content = templatefile("${path.module}/index.html.tpl", {
    bucket_name = aws_s3_bucket.website.id
    timestamp   = timestamp()
  })
  content_type = "text/html"
  depends_on   = [aws_s3_bucket_website_configuration.website]
}

output "website_url" {
  value = "http://${aws_s3_bucket.website.bucket}.s3-website-us-east-1.amazonaws.com"
}

output "bucket_name" {
  value = aws_s3_bucket.website.bucket
}
