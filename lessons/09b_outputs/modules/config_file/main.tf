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

variable "app_name" {
  type = string
}

resource "local_file" "this" {
  filename = var.filename
  content  = "app = ${var.app_name}"
}

// 第 1 站：模块把内部的值交出去。没有写成 output 的，外面拿不到
output "file_path" {
  value = local_file.this.filename
}

// id 要等文件真的创建之后才知道，就像 AWS 里 VPC 的 id
output "file_id" {
  value = local_file.this.id
}
