---
marp: true
theme: default
paginate: true
---

# Lesson 5b: `count` or `for_each`?

Choosing from the business side

---

## The scenario

Three teams, one database each: finance, marketing, sales.

Finance is closed. Only its database should go.

---

## `count` + list: tracked by seat number

```hcl
count   = length(var.teams)
content = "Database for ${var.teams[count.index]}"
```

| Seat | Before | After | Result |
|---|---|---|---|
| `[0]` | finance | marketing | replaced |
| `[1]` | marketing | sales | replaced |
| `[2]` | sales | (none) | destroyed |

---

## `for_each`: tracked by name

```hcl
for_each = toset(var.teams)
content  = "Database for ${each.key}"
```

Only `["finance"]` is destroyed.

---

## Why was `count` 3 → 2 fine?

It removes the last seat, so nobody moves.

Removing the first or middle one shifts everyone after it.

---

## Ask one question

Does each item have its own identity?

- Yes (teams, customers, users): `for_each`
- No, it is an on/off switch: `count`
- No, they are identical copies: `count`

---

## Exercise (plan only)

1. Remove finance: compare `by_count` and `by_name`
2. Remove sales: why is nothing replaced?
3. Add design at the front: guess first, then plan
4. Set `enable_audit=false`
