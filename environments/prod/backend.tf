terraform {
  backend "s3" {
    bucket       = "terraform-state-mumbai-komalgit-2024"
    key          = "prod/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
    encrypt      = true
  }
}
