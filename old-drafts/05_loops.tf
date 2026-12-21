# LESSON 5: Loops, using count and for_each
#
# Python analogy:
#   for name in names: make_file(name)
#   ->
#   for_each = toset(names)
#
# Terraform has NO while loop and NO for loop statement.
# count and for_each are the only ways to create several things from one block.
#
# for_each (preferred): each item gets a stable key. each.key and each.value give you the item.
# count: makes a numbered list. count.index gives you 0, 1, 2...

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

# Try: remove "raw" from var.teams and read the plan.
# With for_each, only that one item is removed.
# With count, removing an item shifts the numbers, which can recreate things.
