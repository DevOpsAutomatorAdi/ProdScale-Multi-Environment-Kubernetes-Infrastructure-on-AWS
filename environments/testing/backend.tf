terraform {
  backend "s3" {
    bucket         = "terraform-state-mycompany-testing"
    key            = "eks/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
