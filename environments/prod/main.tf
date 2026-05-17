provider "aws" {
  region = "ap-south-1"
}

module "s3_bucket" {
  source      = "../../modules/s3_bucket"
  bucket_name = "terraform-mumbai-prod-bucket-komalgit-2024"
  environment = "prod"
  region      = "ap-south-1"
}

output "prod_bucket_arn" {
  value = module.s3_bucket.bucket_arn
}

output "prod_bucket_name" {
  value = module.s3_bucket.bucket_name
}
