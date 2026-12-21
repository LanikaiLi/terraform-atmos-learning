---
marp: true
theme: default
paginate: true
---

# Lesson 2: Variables, Types, Locals

---

## `variable` = function parameter

```js
function makeSummary(greeting = "Hello", retentionDays = 30) {}
```

```hcl
variable "retention_days" {
  type    = number
  default = 30
}
```

---

## Common types

- `string`: text
- `number`: numbers
- `bool`: true or false
- `list(string)`: array of strings
- `map(string)`: object with string values

---

## `variable` vs `locals`

| | variable | locals |
|---|---|---|
| Comes from | outside (default or -var) | computed inside the code |
| Read with | `var.name` | `local.name` |
| Set from CLI with -var? | yes | **no** |

---

## Variables cannot be reassigned

```js
let x = 1;
x = 2;   // fine in JavaScript
```

In Terraform, each name is defined once.

---

## Three ways to set a variable

1. Change the `default`
2. `terraform plan -var 'greeting=Hey'`
3. A `terraform.tfvars` file (later)

---

## Exercise

1. Run `terraform plan`
2. Set `greeting` with `-var`
3. Try `-var 'env_name=sbx'` on a `local`. It fails: **locals are not inputs.**
