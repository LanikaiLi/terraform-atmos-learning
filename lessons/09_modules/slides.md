---
marp: true
theme: default
paginate: true
---

# 第 9 课：Module

可复用的函数

---

## Python 类比

```python
def make_greeting_file(filename, greeting): ...
```

- 模块 = 函数定义
- `module "x" { }` = 调用函数

---

## 三部分

- 输入：`variable`
- 创建：`resource`
- 输出：`output`

---

## 外部怎么用

- 传参：在 `module` 块里写
- 取结果：`module.greeting.file_path`

---

## Atmos 的 component

本质上就是 module

Atmos 替你调用它

---

## 练习

1. apply 后找到 out 里的文件
2. 改 greeting，看 plan
3. 加一个 output 引用模块结果
