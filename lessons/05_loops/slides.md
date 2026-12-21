---
marp: true
theme: default
paginate: true
---

# Lesson 5: Loops

`count` and `for_each`

---

## No `for` or `while` statements

Only two ways to create many things:

- `count`
- `for_each`

---

## JavaScript comparison

```js
["raw", "curated"].forEach((team) => makeFile(team));
```

```hcl
for_each = var.teams
```

---

## `count`: numbered

- `count = 3` gives 0, 1, 2
- `count.index` is the number

---

## `for_each`: named

- `each.key`: the name
- `each.value`: the value

---

## Key difference

| | count | for_each |
|---|---|---|
| Identity | number | name |
| Remove middle item | later items shift and get recreated | only that item changes |
| Use for | simple switches, fixed counts | most cases |

---

## Why `count` shifts

Terraform identifies items by position.
Remove item 1, and item 2 becomes item 1.
Terraform thinks item 2 changed, so it recreates it.

---

## Exercise

1. Change `teams` to just `curated`. Which item does the plan delete?
2. Change `count` to 2. What does the plan show?
