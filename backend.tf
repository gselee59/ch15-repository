terraform {
  backend "s3" {
    bucket = "ch15-208850415903"
    key = "terraform/state/terraform.tfstate"
    region = "ap-northeast-2"
  }
}