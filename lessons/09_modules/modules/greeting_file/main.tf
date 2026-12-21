terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

variable "filename" {
  type = string
}

variable "greeting" {
  type = string
}

resource "local_file" "this" {
  filename = var.filename
  content  = var.greeting
}

output "file_path" {
  value = local_file.this.filename
}
