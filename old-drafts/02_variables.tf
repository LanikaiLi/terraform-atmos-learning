# LESSON 2: Variables, types, and locals
#
# Python analogy:
#   variable  ~ a function parameter with a default value
#   locals    ~ constants defined inside the module
#
# Types: string, number, bool, list(string), map(string), object({...})
#   Python: str, int/float, bool, list[str], dict[str, str]
#
# Variables are read-only. You cannot reassign them later in the code.
# That is a big difference from Python.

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

locals {
  # Constant-like values, used inside this folder only.
  env_name = "dev"
}

# Reading a variable always uses var.<name>
# Reading a local always uses local.<name>
