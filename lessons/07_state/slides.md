---
marp: true
theme: default
paginate: true
---

# Lesson 7: State

Terraform's ledger

---

## What state is

A ledger that maps:

code name -> real object

Terraform uses it to know what it created.

---

## Migration table analogy

Like a database migrations table.
It records what has been applied, and to what.

---

## Safe commands

- `terraform state list`: list names
- `terraform show`: show details

---

## The rename trap

Rename `hello` to `greeting`.

Terraform sees: old one gone, new one added.
Result: `-/+` (delete and recreate).

---

## Fix: `moved` block

```hcl
moved {
  from = local_file.hello
  to   = local_file.greeting
}
```

The rename is written in code, so git tracks it.

---

## Never edit state by hand

- Its structure is fixed
- It can contain secrets
- Two people editing it at once corrupts it

---

## Exercise

1. `terraform state list` and `terraform show`
2. Rename, check for `-/+`
3. Add `moved`, check for "has moved"
