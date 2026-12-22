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

variable "config_path" {
  type = string
}

variable "config_id" {
  type = string
}

resource "local_file" "this" {
  filename = var.filename
  content  = "Config is at ${var.config_path}, id = ${var.config_id}"
}

output "file_path" {
  value = local_file.this.filename
}
