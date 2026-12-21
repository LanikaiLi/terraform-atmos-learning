---
marp: true
theme: default
paginate: true
---

# 第 4 课：条件判断

---

## Terraform 没有 if / else

用 `? :` 代替

```hcl
count = var.enable_logs ? 1 : 0
```

---

## 读法

```
条件 ? 条件为真时的值 : 条件为假时的值
```

---

## Python 对应

```python
count = 1 if enable_logs else 0
```

---

## count 是开关

- `count = 1`：建一份
- `count = 0`：一份都不建

---

## 注意 [0]

被 count 控制的资源是列表

访问要写 `local_file.optional_log[0]`

---

## 练习

1. `terraform plan -var 'enable_logs=false'`
2. 看 optional_log 是否从计划中消失
