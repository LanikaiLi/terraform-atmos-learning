---
marp: true
theme: default
paginate: true
---

# Lesson 4: Conditionals

---

## No `if / else` statements

Terraform uses a ternary expression:

```hcl
count = var.enable_logs ? 1 : 0
```

Read it as: `condition ? if_true : if_false`

---

## JavaScript comparison

```js
const count = enableLogs ? 1 : 0;
```

Same idea.

---

## `count` works as an on/off switch

- `count = 1`: create one
- `count = 0`: create none

---

## Index a resource with `count`

With `count`, the resource is a list.
Access it with `[0]`:

```hcl
local_file.optional_log[0].filename
```

---

## Exercise

1. `terraform plan -var 'enable_logs=false'`
2. Check that `optional_log` disappears from the plan
