terraform {
  backend "s3" {
    bucket = "terraform-project-storage-f09e814a"
    key    = "terraform/state/terraform.tfstate"
    region = "ap-south-1"
  }
}