terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }

  backend "s3" {
    bucket = "remote-backend"
    dynamodb_table = "StateLockingTable"
    region = "us-east-1"
    key = "terraform.tfstate"
  }
}
