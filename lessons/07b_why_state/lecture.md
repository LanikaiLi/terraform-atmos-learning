# 第 7b 课：为什么需要账本（state）

## 这节课学什么

第 7 课讲了 state 是什么。这一课用**四个实验**证明它为什么必须存在。做完之后，你不需要靠记忆，而是亲眼看到结果。

这一课的四个实验：

1. 账本记着「名字 → 真实东西」的对应关系
2. 从代码里删掉一段，Terraform 知道要删真实的东西
3. 真实世界被人手动改了，plan 能发现
4. 账本丢了，Terraform 会以为什么都不存在

## 先看一个前提

在 `lessons/07b_why_state` 里：

```
terraform init
terraform apply
```

现在有两件事是对的：

- 代码里有 `report` 和 `notes` 两个 resource
- 真实世界里有 `out/report.txt` 和 `out/notes.txt`

账本里也记着这两个对应关系。

---

## 实验 1：账本记着「名字 → 真实东西」

运行：

```
terraform state list
terraform show
```

`state list` 会列出两个名字：`local_file.report` 和 `local_file.notes`。

**关键问题**：真实世界里，这两个文件只有路径和内容，没有「我是 report」这样的名字。是账本把代码里的名字和真实文件连起来的。

练习：看 `terraform show`，找到 `report` 对应的文件路径。

---

## 实验 2：删掉代码，Terraform 知道要删真实的东西

1. 打开 `main.tf`，把整个 `resource "local_file" "notes" { ... }` 块删掉，保存
2. 运行 `terraform plan`

你会看到 `notes` 前面是 `-`，表示要删除。

**关键问题**：代码里已经没有 `notes` 了。Terraform 为什么还知道要删 `out/notes.txt`？

答案：账本记得「`notes` 是我建的」。没有账本，它只能看到一个文件，不知道是谁建的，也就不敢删。

练习：

1. 运行 `terraform apply`，确认 `out/notes.txt` 被删掉了
2. 把 `notes` 块加回 `main.tf`，再 `terraform apply`，文件会重新出现

---

## 实验 3：真实世界被人手动改了，plan 能发现

1. 不要改代码，手动修改真实文件：

```
echo "someone edited this by hand" > out/report.txt
```

2. 运行 `terraform plan`

plan 会显示 `report` 需要修改（`~`），把内容改回 `daily report v1`。

**关键问题**：代码没变，账本也没变，为什么 plan 还会有变化？

答案：plan 比较的是代码和真实世界，真实世界变了，plan 就能发现。这就是 drift（漂移）。

练习：运行 `terraform apply` 把它改回来，再用 `cat out/report.txt` 确认。

---

## 实验 4：账本丢了，Terraform 会以为什么都不存在

**注意：这个实验只在练习文件夹里做，不要在真实项目里做。**

1. 先确认账本存在：`ls terraform.tfstate`
2. 把账本挪走（不删除，只改名）：

```
mv terraform.tfstate terraform.tfstate.backup
```

3. 运行 `terraform plan`

你会看到 `report` 和 `notes` 都是 `+`，表示要新建。

**关键问题**：真实文件 `out/report.txt` 明明还在，为什么 Terraform 说要新建？

答案：没有账本，Terraform 不知道这些文件是它建的，所以认为「什么都不存在」。如果你真的 apply，它会覆盖这些文件。它是诚实地在报告它的理解，问题在于账本丢了。

4. **把账本挪回来，不要 apply**：

```
mv terraform.tfstate.backup terraform.tfstate
terraform plan
```

plan 应该恢复到「No changes」或者只有你之前的改动。

---

## 四个实验的结论

| 实验 | 没有账本，会怎样 |
|---|---|
| 1. 名字和真实东西的对应 | 找不到哪个文件对应哪个代码块 |
| 2. 删掉代码 | 不知道要删什么，也不敢删 |
| 3. 真实世界被改 | 也能发现，但不知道原来是什么样 |
| 4. 账本丢了 | 认为什么都不存在，会覆盖真实文件 |

**一句话总结**：代码说的是「想要什么」，真实世界说的是「现在是什么」，账本说的是「我建过什么」。缺了账本，Terraform 就无法判断「这个东西是不是我管理的」。

## 常见错误

- **在真实项目里挪走 state**：这会让 Terraform 误以为没有东西存在，后果很严重
- **以为删掉代码就会删掉真实的东西**：只有 plan 显示 `-` 并且你 apply 了，才会删
- **忘了账本丢了之后要挪回来**：实验后一定要 `mv` 回去

## 小测验

1. 删掉代码里的一个 resource，plan 为什么还能知道要删真实的东西？
2. 账本丢了，plan 为什么显示 `+`？
3. 代码和账本都没变，plan 为什么还会有 `~`？
