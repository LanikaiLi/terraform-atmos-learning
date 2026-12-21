# LESSON 6: for expressions (list comprehensions)
#
# Python analogy:
#   [name.upper() for name in names]
#   ->
#   [for name in var.names : upper(name)]
#
# This is an EXPRESSION that produces a value (list or map).
# It is different from the for_each loop in lesson 5, which creates resources.
#
# Map form: { for k, v in ... : k => v }  is like a dict comprehension.

variable "names" {
  type    = list(string)
  default = ["ana", "ben", "chen"]
}

locals {
  upper_names = [for n in var.names : upper(n)]          # ["ANA", "BEN", "CHEN"]
  name_lengths = { for n in var.names : n => length(n) }  # {ana = 3, ben = 3, chen = 4}
}

output "upper_names" {
  value = local.upper_names
}

output "name_lengths" {
  value = local.name_lengths
}
