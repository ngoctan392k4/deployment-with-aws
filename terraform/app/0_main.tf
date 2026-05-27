data "terraform_remote_state" "foundation" {
  backend = "local"

  config = {
    path = "../foundation/terraform.tfstate"
  }
}


provider "aws" {
  region = "${data.terraform_remote_state.foundation.outputs.aws_region}"
}