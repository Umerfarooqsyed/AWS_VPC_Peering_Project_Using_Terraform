
terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Default Provider
provider "aws" {
  region = "us-east-2"
}


# Provider for result app
provider "aws" {
  region = var.result_app_region
  alias  = "result_app"
}

# Provider for vote app
provider "aws" {
  region = var.vote_app_region
  alias  = "vote_app"
}