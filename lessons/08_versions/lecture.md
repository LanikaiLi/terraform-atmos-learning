# 第 8 课：版本约束和锁文件

## 这节课学什么

- 怎么在 `.tf` 里写 `version`，对应 npm 的 `package.json`
- `.terraform.lock.hcl` 是什么，对应 `package-lock.json`
- `~>`、`>=` 这些符号是什么意思
- 什么时候用 `terraform init -upgrade`

## 先用 npm 类比

| npm | Terraform |
|---|---|
| `package.json` 里的 `"^2.0.0"` | `.tf` 里的 `version = "~> 2.0"` |
| `package-lock.json` | `.terraform.lock.hcl` |
| `npm update` | `terraform init -upgrade` |

## 版本符号

| 写法 | 意思 | 例子 |
|---|---|---|
| `"~> 2.0"` | 2.x 的任何版本，不允许 3.0 | 允许 2.5.1 |
| `">= 1.5.0"` | 1.5.0 或更高，没有上限 | 允许 2.0、3.0，危险 |
| `"2.1.0"` | 只能是这一个版本 | 完全固定 |

`~> 2.0` 和 npm 的 `^2.0.0` 很像：允许同一个大版本内的更新，不允许跨大版本。

## 为什么要写 version

第 1 课我们没写 version，`terraform init` 就取了安装那天的最新版。结果是：

- 你今天装的和同事下周装的可能不一样
- 大版本升级可能改了资源的参数，plan 会显示大量意外改动

所以 version 是团队里的「约定」，就像 `package.json` 的版本范围。

## 锁文件：实际装了什么

`init` 之后生成的 `.terraform.lock.hcl` 记录了：

- 实际装的版本号
- 每个版本的校验码（hash），保证下载的东西没有被篡改

这个文件要提交到 git。它就是「收据」。

## 动手练习

在 `lessons/08_versions` 里：

```
terraform init
terraform version
```

1. 打开 `.terraform.lock.hcl`，找到 `version` 那一行，记下数字
2. 把 `main.tf` 里的 `~> 2.0` 改成 `~> 1.0`，再 `terraform init`，看会报什么错
3. 改回 `~> 2.0`，再 `terraform init -upgrade`，看锁文件有没有变化

## 常见错误

- **只改了 main.tf，没重新 init**：要跑 `terraform init` 让锁文件更新
- **把锁文件加进 .gitignore**：应该提交，它保证团队版本一致
- **用 `>=` 没上限**：大版本升级会悄悄发生

## 小测验

1. `~> 2.0` 允许装 3.0.0 吗？
2. 想升级 provider 版本，用哪个命令？
