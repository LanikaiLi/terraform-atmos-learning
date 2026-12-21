terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

resource "local_file" "hello" {
  filename = "${path.module}/out/state-demo.txt"
  content  = "This file is tracked by state"
}
