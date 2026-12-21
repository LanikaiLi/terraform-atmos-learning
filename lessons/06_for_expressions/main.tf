variable "names" {
  type    = list(string)
  default = ["ana", "ben", "chen"]
}

locals {
  upper_names  = [for n in var.names : upper(n)]
  name_lengths = { for n in var.names : n => length(n) }
}

output "upper_names" {
  value = local.upper_names
}

output "name_lengths" {
  value = local.name_lengths
}
