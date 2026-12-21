# LESSON 3: Referencing values and string interpolation
#
# Python analogy:
#   "${var.env}" inside a string is like an f-string: f"{env}"
#   var.x / local.x are just reading a name, like using a variable in Python.
#
# Also: resources can reference each other.
#   local_file.summary.filename  reads the filename attribute of another resource.

variable "env" {
  type    = string
  default = "dev"
}

locals {
  bucket_like_name = "logs-${var.env}"   # f"logs-{env}"
}

resource "local_file" "summary" {
  filename = "${path.module}/out/summary-${var.env}.txt"
  content  = "Environment: ${var.env}"
}

resource "local_file" "copy_of_summary" {
  # Reads the filename of the resource above, like using another object's attribute.
  filename = "${path.module}/out/copy-of-${basename(local_file.summary.filename)}"
  content  = local_file.summary.content
}
