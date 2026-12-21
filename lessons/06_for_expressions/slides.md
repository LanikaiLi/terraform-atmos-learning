---
marp: true
theme: default
paginate: true
---

# Lesson 6: `for` Expressions

Like `Array.map` in JavaScript

---

## Array.map vs for expression

```js
names.map((n) => n.toUpperCase());
```

```hcl
[for n in var.names : upper(n)]
```

---

## Object form

```js
Object.fromEntries(names.map((n) => [n, n.length]));
```

```hcl
{ for n in var.names : n => length(n) }
```

`=>` means "key maps to value".

---

## `for` expression vs `for_each`

| | for expression | for_each |
|---|---|---|
| Does | computes a value | creates real resources |
| Used in | locals, output | resource, module |

**One line:** for expressions compute. for_each creates.

---

## `output`

- Shows a value after `apply`
- Like a function's `return`

---

## Exercise

1. Change `names` and read the outputs
2. Add a filter: `if length(n) > 3`
