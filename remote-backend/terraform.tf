terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }

  backend "s3" {
    bucket = "kabir-tfstate-v2"
    use_lockfile = true
    region = "us-east-1"
    key = "terraform.tfstate"
  }
}
