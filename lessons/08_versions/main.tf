terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

resource "local_file" "versioned" {
  filename = "${path.module}/out/versioned.txt"
  content  = "This provider version is pinned"
}
