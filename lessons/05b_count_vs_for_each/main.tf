terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

variable "teams" {
  type    = list(string)
  default = ["finance", "marketing", "sales"]
}

variable "enable_audit" {
  type    = bool
  default = true
}

// 容易出事的写法：按位置管理团队。地址是 by_count[0]、[1]、[2]
resource "local_file" "by_count" {
  count    = length(var.teams) // 名单有几个名字，就创建几份
  filename = "${path.module}/out/by_count/${var.teams[count.index]}.txt"
  content  = "Database for ${var.teams[count.index]}"
}

// 推荐的写法：按名字管理团队。地址是 by_name["finance"] 等
resource "local_file" "by_name" {
  for_each = toset(var.teams) // for_each 不接受 list，所以转成 set
  filename = "${path.module}/out/by_name/${each.key}.txt"
  content  = "Database for ${each.key}"
}

// count 适合的场景：开关
resource "local_file" "audit" {
  count    = var.enable_audit ? 1 : 0
  filename = "${path.module}/out/audit.txt"
  content  = "audit is on"
}
