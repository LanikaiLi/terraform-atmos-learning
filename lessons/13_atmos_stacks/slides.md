---
marp: true
theme: default
paginate: true
---

# 第 13 课：Stack 继承和覆盖

---

## Python 类比

```python
dev  = {**DEFAULTS, "greeting": "Hello from dev"}
prod = {**DEFAULTS}
```

---

## 三个角色

- catalog：共同的默认值
- import：继承
- stack 里的值：覆盖

---

## 目录

- `catalog/`：共同配置，不是 stack
- `dev.yaml`：继承并覆盖
- `prod.yaml`：只继承

---

## 优先级

当前文件的值 > import 进来的值

---

## 不要猜

运行 plan，比较结果

`atmos terraform plan greeting_file -s dev`

---

## 为什么这样设计

共同配置只写一次

改一处，所有 stack 都受益

---

## 练习

1. 对比 dev 和 prod 的 content
2. 改 catalog 的默认值，看谁变
3. 在 prod 里加覆盖，验证优先级
