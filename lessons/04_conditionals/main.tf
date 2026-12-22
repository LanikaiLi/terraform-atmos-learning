terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

variable "enable_logs" {
  type    = bool
  default = false
}

resource "local_file" "optional_log" {
  count    = var.enable_logs ? 1 : 0
  filename = "${path.module}/out/optional.log"
  content  = "logs are on"
}

// 内部引用：在 resource 自己里面，用 count.index 拿到当前这一份的编号（0, 1, 2）
resource "local_file" "numbered_log" {
  count    = 3
  filename = "${path.module}/out/log-${count.index}.txt"
  content  = "this is log number ${count.index}"
}

// 外部引用：在别的地方引用带 count 的 resource，要用 [编号] 指定是哪一份
output "second_log_filename" {
  value = local_file.numbered_log[1].filename
}

// optional_log 可能是 0 份，这时 [0] 不存在，所以先判断开关再取
output "optional_log_filename" {
  value = var.enable_logs ? local_file.optional_log[0].filename : "logs are off"
}
