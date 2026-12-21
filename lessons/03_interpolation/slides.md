---
marp: true
theme: default
paginate: true
---

# 第 3 课：字符串插值和引用

---

## 插值 = f-string

```python
f"out/summary-{env}.txt"
```

```hcl
"out/summary-${var.env}.txt"
```

---

## 引用另一个 resource

```hcl
content = local_file.summary.content
```

意思：我的 content 等于 summary 的 content

---

## 依赖是自动算出来的

Terraform 看到你用了 summary 的值

它会自动决定：先建 summary，再建 copy

你不用写顺序

---

## 常用函数

- `basename(path)`：取文件名
- `upper("dev")`：转大写
- `length(list)`：求长度

---

## path.module

= 当前文件夹的路径

`${path.module}/out/hello.txt` = 当前文件夹下的 out/hello.txt

---

## 练习

1. `terraform plan`，看 copy 的 content
2. `terraform plan -var 'env=prod'`，看文件名变化
3. 把 copy 的 content 改成固定文字，看依赖是否消失
