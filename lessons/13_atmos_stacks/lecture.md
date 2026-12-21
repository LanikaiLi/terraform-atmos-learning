# 第 13 课：Stack 的继承（import）和覆盖

## 这节课学什么

- 为什么要把共同的配置放进 `catalog/`
- `import` 怎么把配置引进来
- 「覆盖」是什么意思，谁优先
- 怎么判断最终生效的值

## 先用 JavaScript 类比

```js
// catalog：共同的默认值
const DEFAULTS = { greeting: "Default greeting from catalog" };

// dev：继承默认值，但覆盖一个
const dev = { ...DEFAULTS, greeting: "Hello from dev (overrides catalog)" };

// prod：只用默认值
const prod = { ...DEFAULTS };
```

- `catalog/` = 共同的默认配置
- `import` = 继承
- 在 stack 里写的值 = 覆盖

## 目录结构

```
stacks/
├── catalog/
│   └── greeting.yaml     # 共同配置，不会被当成 stack（atmos.yaml 里排除了）
├── dev.yaml              # import catalog，并覆盖 greeting
└── prod.yaml             # import catalog，使用默认值
```

## 读 dev.yaml

```yaml
import:
  - catalog/greeting      # 引入 catalog/greeting.yaml

vars:
  stage: dev

components:
  terraform:
    greeting_file:
      vars:
        greeting: "Hello from dev (overrides catalog)"   # 覆盖
```

## 优先级规则（很重要）

同一个值，有多个地方定义时：

**当前文件里写的值 > import 进来的值**

所以 dev 的 `greeting` 会用 `Hello from dev (overrides catalog)`，而不是 catalog 里的默认值。

prod 没有写 greeting，所以用 catalog 的默认值。

## 怎么判断最终的值

不要猜。运行 plan，看结果。

```
atmos terraform plan greeting_file -s dev
atmos terraform plan greeting_file -s prod
```

比较两次的 plan 输出里 `content` 的值。

## 为什么要这样设计

真实的 Atmos 项目里，很多 stack 共享同样的配置（比如同样的 backend、同样的 provider 版本）。如果每个 stack 都复制粘贴，改一处要改很多处，很容易漏。

用 catalog + import，共同的部分只写一次。

## 动手练习

在 `lessons/13_atmos_stacks` 里：

```
atmos terraform plan greeting_file -s dev
atmos terraform plan greeting_file -s prod
```

1. 记下两个 stack 的 `content` 值，确认 dev 是覆盖后的，prod 是默认的
2. 在 `catalog/greeting.yaml` 里改默认值，两个 stack 的结果会怎样？（dev 不会变，prod 会变）
3. 在 `prod.yaml` 里加一行覆盖，验证优先级

## 常见错误

- **忘了 import**：catalog 的值不会生效
- **import 路径写错**：要写相对于 `stacks/` 的路径，不带 `.yaml`
- **在 catalog 里写 stack 的专属值**：catalog 只放共同的默认值
- **以为 catalog 会被当成 stack 运行**：atmos.yaml 里已经排除了它

## 小测验

1. dev 和 catalog 同时定义了 greeting，哪个生效？
2. 为什么 catalog 要放在单独的文件夹里？
