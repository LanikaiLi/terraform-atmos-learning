---
marp: true
theme: default
paginate: true
---

# Lesson 8: Versions and the Lock File

---

## Two files, two roles

- `version` in `main.tf`: the constraint (like `package.json`)
- `.terraform.lock.hcl`: the exact versions installed (like `package-lock.json`)

---

## Version operators

- `~> 2.0`: any 2.x, not 3.0 (like npm `^2.0.0`)
- `>= 1.5.0`: no upper limit. Risky.
- `2.1.0`: exact

---

## Why set a version

Without it, `init` picks the newest version on that day.

Your machine and a teammate's machine can end up different.

---

## Commit the lock file

It records the exact version and checksum.
Everyone and CI get the same provider.

---

## Upgrading

`terraform init -upgrade` updates the lock file.
Like `npm update`.

---

## Exercise

1. Find the version in the lock file
2. Change to `~> 1.0`, run init, read the error
3. Restore it, then `terraform init -upgrade`
