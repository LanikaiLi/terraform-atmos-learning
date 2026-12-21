terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

variable "enable_logs" {
  type    = bool
  default = true
}

resource "local_file" "optional_log" {
  count    = var.enable_logs ? 1 : 0
  filename = "${path.module}/out/optional.log"
  content  = "logs are on"
}
