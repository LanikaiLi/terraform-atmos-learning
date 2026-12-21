---
marp: true
theme: default
paginate: true
---

# Lesson 9: Modules

A reusable function

---

## JavaScript comparison

```js
// greetingFile.js
export function makeGreetingFile({ filename, greeting }) { /* ... */ }

// main.js
const path = makeGreetingFile({ filename: "out/demo.txt", greeting: "Hi" });
```

---

## Three parts

- Inputs: `variable` blocks
- Work: `resource` blocks
- Outputs: `output` blocks

---

## Calling a module

```hcl
module "greeting" {
  source   = "./modules/greeting_file"
  filename = "..."
  greeting = "..."
}
```

Read a result: `module.greeting.file_path`

---

## Atmos components are modules

Atmos calls the module for you.
Stacks provide the inputs.

---

## Exercise

1. Apply and find `out/module-demo.txt`
2. Change `greeting`, check for `~` vs `-/+`
3. Add an output that reads `module.greeting.file_path`
