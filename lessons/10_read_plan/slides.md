---
marp: true
theme: default
paginate: true
---

# 第 10 课：读懂 plan

像读 git diff

---

## 四个符号

- `+` 新建
- `~` 原地修改
- `-/+` 删掉重建（最危险）
- `-` 删除

---

## forces replacement

这个参数云端不能原地改

只能删掉重建

---

## known after apply

要等 apply 才知道的值

通常正常，不用慌

---

## 读 plan 的顺序

1. 看最后一行的汇总
2. destroy 不是 0 就逐行看
3. 找 forces replacement
4. 确认每个变化都是预期的

---

## 练习

1. 改 content，看 `~`
2. 改 filename，看 `-/+`
3. 不改代码，看 No changes
