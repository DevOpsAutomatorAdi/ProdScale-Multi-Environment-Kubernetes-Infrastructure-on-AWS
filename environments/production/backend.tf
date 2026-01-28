terraform {
  backend "s3" {
    bucket         = "terraform-state-mycompany-prod"
    key            = "eks/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
