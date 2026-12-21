---
marp: true
theme: default
paginate: true
---

# 第 2 课：变量、类型和 locals

---

## variable 就是函数参数

```python
def make_summary(greeting="Hello", retention_days=30): ...
```

```hcl
variable "retention_days" {
  type    = number
  default = 30
}
```

---

## 常用类型

- `string`：文字
- `number`：数字
- `bool`：true / false
- `list(string)`：一排文字
- `map(string)`：键值对

---

## variable vs locals

| | variable | locals |
|---|---|---|
| 来源 | 外面传入 / default | 代码里计算 |
| 引用 | `var.x` | `local.x` |

---

## 最大的不同：不能重新赋值

```python
x = 1
x = 2   # Python 可以
```

Terraform 里每个名字只能定义一次

---

## 三种传值方式

1. 改 default
2. `terraform plan -var 'greeting=Hey'`
3. 写在 `terraform.tfvars` 里（以后会学）

---

## 练习

1. `terraform plan` 看默认输出
2. 用 `-var` 改 greeting，看 plan 的变化
3. 故意把 type 写错，看报错信息
