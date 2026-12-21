# LESSON 1: Blocks and arguments
#
# Python analogy: a block is like creating an object with a name and settings.
#   resource "local_file" "hello" { ... }
#   ~ hello = LocalFile(type="local_file", name="hello", **settings)
#
# Pieces:
#   resource          -> block type (what kind of thing to create)
#   "local_file"      -> the resource type (comes from the provider)
#   "hello"           -> YOUR local name, used to refer to it later in this code
#   content = "..."   -> an argument: key = value
#
# Try: change the content, then run `terraform plan` and read the diff.

terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

resource "local_file" "hello" {
  filename = "${path.module}/out/hello.txt"
  content  = "Hello from Terraform"
}
