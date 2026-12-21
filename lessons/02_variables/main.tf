variable "greeting" {
  type    = string
  default = "Hello"
}

variable "retention_days" {
  type    = number
  default = 30
}

variable "enable_logs" {
  type    = bool
  default = true
}

variable "team_members" {
  type    = list(string)
  default = ["ana", "ben"]
}

variable "tags" {
  type = map(string)
  default = {
    owner = "ana"
    team  = "platform"
  }
}

locals {
  env_name    = "dev"
  owner_upper = upper(var.tags["owner"]) // 由 variable 计算出来，外面不能直接传入
}

terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

resource "local_file" "config_summary" {
  filename = "${path.module}/out/summary.txt" // ${path.module} is the current module's directory, for example: /Users/lip2/code/terraform-atmos-learning/lessons/02_variables
  content  = "${var.greeting} from ${local.env_name}. Keep logs for ${var.retention_days} days. Owner: ${local.owner_upper}."
}
