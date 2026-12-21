---
marp: true
theme: default
paginate: true
---

# Lesson 12: Atmos Structure

---

## What Atmos does

Terraform manages one environment.
Atmos runs the same code across many environments with different inputs.

---

## Analogy

- Component = function (the code)
- Stack = arguments for each environment
- Atmos = calls the function with each stack's arguments

---

## Three places

- `atmos.yaml`: global settings
- `components/terraform/`: Terraform code
- `stacks/`: YAML files with environment values

---

## Key link

Stack `vars` become component `variable` values.

---

## name_pattern

`name_pattern: "{stage}"` names each stack by its `stage` value.

`stage: dev` gives a stack called `dev`.

---

## Run it

```
atmos terraform plan greeting_file -s dev
```

---

## Exercise

1. Plan the dev stack
2. Change the greeting, plan again
3. Add `prod.yaml` and plan prod
