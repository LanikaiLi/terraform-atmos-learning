terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

variable "env" {
  type    = string
  default = "dev"
}

resource "local_file" "summary" {
  filename = "${path.module}/out/summary-${var.env}.txt"
  content  = "Environment: ${var.env}"
}

resource "local_file" "copy_of_summary" {
  filename = "${path.module}/out/copy-of-${basename(local_file.summary.filename)}"
  content  = local_file.summary.content
}
