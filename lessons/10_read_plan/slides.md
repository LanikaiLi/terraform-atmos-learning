---
marp: true
theme: default
paginate: true
---

# Lesson 10: Reading the Plan

Like reading `git diff`

---

## Four symbols

- `+` create
- `~` update in place
- `-/+` delete and recreate (most dangerous)
- `-` delete

---

## forces replacement

The cloud cannot change this attribute in place.
Terraform must delete and recreate.

---

## known after apply

The value is only known after apply, such as an ID.
Usually normal.

---

## Reading order

1. Read the summary line: `Plan: X to add, Y to change, Z to destroy`
2. If destroy is not 0, read each deletion
3. Search for `forces replacement`
4. Confirm every change is expected

---

## Exercise

1. Change `content`: expect `~`
2. Change `filename`: expect `-/+` with `forces replacement`
3. Change nothing: expect "No changes"
