---
marp: true
theme: default
paginate: true
---

# Lesson 13: Stack Inheritance and Overrides

---

## JavaScript comparison

```js
const defaults = { greeting: "Default from catalog" };
const dev = { ...defaults, greeting: "Hello from dev" };
const prod = { ...defaults };
```

---

## Three roles

- Catalog: shared defaults
- `import`: inherit them
- Values in a stack: override them

---

## Folder layout

- `catalog/`: shared config, not a stack
- `dev.yaml`: imports and overrides
- `prod.yaml`: imports only

---

## Priority

Values in the current file win over imported values.

---

## Do not guess

Run plan and compare:

```
atmos terraform plan greeting_file -s dev
atmos terraform plan greeting_file -s prod
```

---

## Why this design

Shared settings are written once.
Change them in one place, and all stacks benefit.

---

## Exercise

1. Compare the dev and prod content values
2. Change the catalog default. Which stack changes?
3. Add an override to prod. Check priority.
