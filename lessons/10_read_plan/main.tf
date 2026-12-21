terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

variable "filename" {
  type    = string
  default = "out/plan-demo.txt"
}

variable "content" {
  type    = string
  default = "version one"
}

resource "local_file" "demo" {
  filename = "${path.module}/${var.filename}"
  content  = var.content
}
