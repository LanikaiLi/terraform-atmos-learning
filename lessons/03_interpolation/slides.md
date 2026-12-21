---
marp: true
theme: default
paginate: true
---

# Lesson 3: Interpolation and References

---

## `${ }` = template literal

```js
`out/summary-${env}.txt`
```

```hcl
"out/summary-${var.env}.txt"
```

---

## Reference another resource

```hcl
content = local_file.summary.content
```

Meaning: my `content` equals the `content` of `summary`.

---

## Dependencies are automatic

Terraform sees that the copy uses `summary`.
It creates `summary` first.
You do not write the order.

---

## Built-in values

- `path.module`: the folder where this `.tf` file lives. Like Node's `__dirname`.
- Nothing to declare. Terraform provides it.

---

## Functions

- `basename(path)`: file name part
- `upper("dev")`: uppercase
- `length(list)`: count items

---

## Exercise

1. Run `terraform plan` and read `copy_of_summary`
2. Run `terraform plan -var 'env=prod'` and watch the file name change
3. Hard-code the copy's `content`. Does the dependency disappear?
