---
marp: true
theme: default
paginate: true
---

# Lesson 1: Blocks and Arguments

---

## The core idea

You **describe** the end state you want.
Terraform compares it with reality and computes the difference.

---

## One block, three parts

```hcl
resource "local_file" "hello" {
  filename = "out/hello.txt"
}
```

- `resource`: the block type. "I want to create something."
- `"local_file"`: what kind of thing.
- `"hello"`: your internal name. Used only inside the code.

---

## Provider = plugin

A provider talks to an outside system.

- `local`: files on your computer
- `aws`: AWS
- `databricks`: Databricks

---

## Four commands

1. `terraform init`: download providers (once)
2. `terraform plan`: show the diff, change nothing
3. `terraform apply`: make the change
4. `terraform destroy`: clean up

---

## Plan symbols

- `+` create
- `~` update in place
- `-` delete

---

## Exercise

1. `terraform init`
2. `terraform plan`, then `terraform apply`
3. Change `content`, plan again, find the `~`
4. `terraform destroy`
