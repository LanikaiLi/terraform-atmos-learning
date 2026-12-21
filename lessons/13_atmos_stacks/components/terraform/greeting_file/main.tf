terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

variable "stage" {
  type = string
}

variable "greeting" {
  type = string
}

resource "local_file" "greeting" {
  filename = "out/greeting-${var.stage}.txt"
  content  = var.greeting
}
