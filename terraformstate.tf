terraform {

  backend "s3" {

    bucket = "eks-exam-platform-terraform-state"

    key = "eks-exam-platform/dev/terraform.tfstate"

    region = "ap-south-1"

    dynamodb_table = "terraform-state-lock"

    encrypt = true

  }

}
