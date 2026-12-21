---
marp: true
theme: default
paginate: true
---

# Lesson 11: Remote State and Locking

---

## Why remote state

Teams must share the state.

Like a Git remote: everyone reads from one shared place.

---

## Backend decides where state lives

- `local`: a file on your machine (practice)
- `s3`: common in teams

---

## The key matters

The key names this state file.
Each component and environment needs its own key.

---

## Why locking

Two people apply at the same time:
the second write overwrites the first.
State no longer matches reality.

Locking allows one apply at a time.

---

## What to look for in Atmos

1. Which backend
2. Which key (component and environment)
3. Whether locking is enabled

---

## Exercise

`terraform state pull` shows where state is read from.
