# 第 9 课：Module（模块）

## 这节课学什么

- module 是什么，对应 JavaScript 的什么
- `source`、输入变量、输出值怎么连起来
- 为什么 Atmos 的 component 本质上就是一个 module

## 先用 JavaScript 类比

```js
// greeting_file.js
export function makeGreetingFile({ filename, greeting }) {
  // ...
  return filename;
}

// main.js
const path = makeGreetingFile({ filename: "out/module-demo.txt", greeting: "Hello" });
```

- `modules/greeting_file/` 就是那个 `.js` 文件，是一个可复用的函数
- `module "greeting" { ... }` 就是调用它
- 传进去的参数是输入变量（variable）
- 返回的值是输出（output）

## 三个部分

```hcl
module "greeting" {               # 调用模块，起一个本地名字
  source   = "./modules/greeting_file"   # 模块在哪里
  filename = "..."                 # 输入：传给模块的 variable
  greeting = "..."
}
```

在模块内部：

- `variable "filename"`：接收输入
- `resource "local_file" "this"`：真正创建东西
- `output "file_path"`：把结果交出去

在外部引用输出：`module.greeting.file_path`

## 为什么叫 this

`resource "local_file" "this"` 里的 `this` 是一个约定，表示「这个模块里唯一的那个东西」。团队的 module 里经常这样写。

## source 的几种写法

| 写法 | 意思 |
|---|---|
| `./modules/xxx` | 本地相对路径（这节课用的） |
| `git::https://...` | 从 git 仓库拿 |
| `terraform-aws-modules/...` | 从 Terraform Registry 拿 |

Atmos 里的 component，本质上就是被 stack 调用的 module，只是 Atmos 替你做了调用这一步。

## 动手练习

在 `lessons/09_modules` 里：

```
terraform init
terraform plan
terraform apply
```

1. 运行后，`module.greeting` 会创建一个文件，检查 `out/module-demo.txt` 是否出现
2. 把 `greeting` 改成别的内容，再 plan，看它是 `~` 还是 `-/+`
3. 在 `main.tf` 里加一个 output，引用 `module.greeting.file_path`

## 常见错误

- **模块里忘了声明 variable**：外面传了参数，模块却没接收，会报 unexpected argument
- **忘了改 source 的路径**：module 找不到会直接报错
- **在模块外直接引用模块里的 resource**：要通过 output 交出来，不能直接用 `local_file.this`

## 小测验

1. 模块的输入用哪个块定义？
2. 外部想拿到模块里创建的文件路径，要用什么？
