terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

resource "local_file" "report" {
  filename = "${path.module}/out/report.txt"
  content  = "daily report v1"
}

resource "local_file" "notes" {
  filename = "${path.module}/out/notes.txt"
  content  = "my notes"
}
