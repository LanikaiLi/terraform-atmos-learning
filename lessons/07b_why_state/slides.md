---
marp: true
theme: default
paginate: true
---

# Lesson 7b: Why Do We Need State?

Four experiments

---

## Three sources of truth

- Code: what I **want**
- State: what I **created** last time
- Real world: what **exists** now

---

## Experiment 1: name -> real object

Real files have no label saying "I am report".
State connects the code name to the file.

---

## Experiment 2: delete from code

Delete the `notes` block. The plan shows `-`.

State remembers Terraform created `notes`, so it is safe to delete.

---

## Experiment 3: change the real world by hand

Code and state do not change, but the plan still shows `~`.

The plan compares code against the real world.

---

## Experiment 4: lose the state file

Rename `terraform.tfstate`. The plan shows `+`.

Terraform thinks nothing exists. It would overwrite real files.

Only do this in the practice folder. Move the file back afterward.

---

## Takeaway

Without state, Terraform cannot tell "mine" from "not mine".
