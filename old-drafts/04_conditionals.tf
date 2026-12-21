# LESSON 4: Conditionals
#
# Python analogy:
#   Python:  count = 1 if enable_logs else 0
#   HCL:     count = var.enable_logs ? 1 : 0
#
# Terraform has NO if/else statements. Use the ternary expression instead:
#   condition ? value_if_true : value_if_false
#
# This is how you create a resource only in some environments.

variable "enable_logs" {
  type    = bool
  default = true
}

resource "local_file" "optional_log" {
  count    = var.enable_logs ? 1 : 0
  filename = "${path.module}/out/optional.log"
  content  = "logs are on"
}

# Try: set enable_logs = false and run `terraform plan`.
# The resource disappears from the plan. That is the whole point of this pattern.
