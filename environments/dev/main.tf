provider "aws" {
  region = "ap-south-1"
}

module "s3_bucket" {
  source      = "../../modules/s3_bucket"
  bucket_name = "terraform-mumbai-dev-bucket-komalgit-2024"
  environment = "dev"
  region      = "ap-south-1"
}

output "dev_bucket_arn" {
  value = module.s3_bucket.bucket_arn
}

output "dev_bucket_name" {
  value = module.s3_bucket.bucket_name
}
