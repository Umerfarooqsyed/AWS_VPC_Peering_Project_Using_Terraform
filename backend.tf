terraform {
  backend "s3" {
    bucket       = "umerfarooqsyed-bucket-for-statefile-terraform-project"
    key          = "vpc-peering-project/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}