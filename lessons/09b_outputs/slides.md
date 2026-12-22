---
marp: true
theme: default
paginate: true
---

# Lesson 9b: Outputs, end to end

Where the value comes from, and who reads it

---

## An output is a `return`

```js
function makeConfig() {
  return { fileId: file.id };
}
const config = makeConfig();
makeNotice({ configId: config.fileId });
```

---

## Who reads an output?

| Output is in | Reader |
|---|---|
| A child module | The calling code: `module.config.file_id` |
| The root folder | You, scripts, or another Terraform project |

Root outputs do not need a reference in the code.

---

## The full path

1. `config` module: `output "file_id"`
2. Root: `config_id = module.config.file_id`
3. `notice` module: `variable "config_id"`

To see it in the terminal, add a root output too.

---

## Why not hard-code it?

Some values exist only after creation, such as a file id or a VPC id.

Plan shows them as `(known after apply)`.

---

## Reading root outputs

```
terraform output
terraform output -raw notice_path
terraform output -json
```

---

## Exercise

1. Apply, then read the outputs in three ways
2. Remove the root `config_id`: does `notice` still work?
3. Try `module.config.local_file.this.id` and read the error
4. Run `terraform graph` and find the arrow between modules
