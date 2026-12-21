terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

variable "teams" {
  type    = set(string)
  default = ["raw", "curated"]
}

resource "local_file" "team_file" {
  for_each = var.teams
  filename = "${path.module}/out/${each.key}.txt"
  content  = "Data for team: ${each.value}"
}

resource "local_file" "numbered" {
  count    = 3
  filename = "${path.module}/out/numbered-${count.index}.txt"
  content  = "This is file number ${count.index}"
}
