# X# Core 方言示例的 VFP 方言转换版

[![zread](https://img.shields.io/badge/Ask_Zread-_.svg?style=flat&color=00b0aa&labelColor=000000&logo=data%3Aimage%2Fsvg%2Bxml%3Bbase64%2CPHN2ZyB3aWR0aD0iMTYiIGhlaWdodD0iMTYiIHZpZXdCb3g9IjAgMCAxNiAxNiIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTQuOTYxNTYgMS42MDAxSDIuMjQxNTZDMS44ODgxIDEuNjAwMSAxLjYwMTU2IDEuODg2NjQgMS42MDE1NiAyLjI0MDFWNC45NjAxQzEuNjAxNTYgNS4zMTM1NiAxLjg4ODEgNS42MDAxIDIuMjQxNTYgNS42MDAxSDQuOTYxNTZDNS4zMTUwMiA1LjYwMDEgNS42MDE1NiA1LjMxMzU2IDUuNjAxNTYgNC45NjAxVjIuMjQwMUM1LjYwMTU2IDEuODg2NjQgNS4zMTUwMiAxLjYwMDEgNC45NjE1NiAxLjYwMDFaIiBmaWxsPSIjZmZmIi8%2BCjxwYXRoIGQ9Ik00Ljk2MTU2IDEwLjM5OTlIMi4yNDE1NkMxLjg4ODEgMTAuMzk5OSAxLjYwMTU2IDEwLjY4NjQgMS42MDE1NiAxMS4wMzk5VjEzLjc1OTlDMS42MDE1NiAxNC4xMTM0IDEuODg4MSAxNC4zOTk5IDIuMjQxNTYgMTQuMzk5OUg0Ljk2MTU2QzUuMzE1MDIgMTQuMzk5OSA1LjYwMTU2IDE0LjExMzQgNS42MDE1NiAxMy43NTk5VjExLjAzOTlDNS42MDE1NiAxMC42ODY0IDUuMzE1MDIgMTAuMzk5OSA0Ljk2MTU2IDEwLjM5OTlaIiBmaWxsPSIjZmZmIi8%2BCjxwYXRoIGQ9Ik0xMy43NTg0IDEuNjAwMUgxMS4wMzg0QzEwLjY4NSAxLjYwMDEgMTAuMzk4NCAxLjg4NjY0IDEwLjM5ODQgMi4yNDAxVjQuOTYwMUMxMC4zOTg0IDUuMzEzNTYgMTAuNjg1IDUuNjAwMSAxMS4wMzg0IDUuNjAwMUgxMy43NTg0QzE0LjExMTkgNS42MDAxIDE0LjM5ODQgNS4zMTM1NiAxNC4zOTg0IDQuOTYwMVYyLjI0MDFDMTQuMzk4NCAxLjg4NjY0IDE0LjExMTkgMS42MDAxIDEzLjc1ODQgMS42MDAxWiIgZmlsbD0iI2ZmZiIvPgo8cGF0aCBkPSJNNCAxMkwxMiA0TDQgMTJaIiBmaWxsPSIjZmZmIi8%2BCjxwYXRoIGQ9Ik00IDEyTDEyIDQiIHN0cm9rZT0iI2ZmZiIgc3Ryb2tlLXdpZHRoPSIxLjUiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4K&logoColor=ffffff)](https://zread.ai/vfp9/XSharp_Examples_For_VFP)

本仓库是 [X-Sharp/XSharpPublic](https://github.com/X-Sharp/XSharpPublic) 中
[`src/Samples`](https://github.com/X-Sharp/XSharpPublic/tree/main/src/Samples)
目录下的示例代码改编版本。示例保留了原始示例的学习目标，并将源码转换为
**X# FoxPro（VFP）方言**，便于 Visual FoxPro 开发者学习 X# 的现代语言特性。

仓库中的项目以 `.xsproj` Visual Studio 项目文件组织，并统一使用 FoxPro 方言编译：

```xml
<Dialect>FoxPro</Dialect>
```

## 示例目录

| 示例 | 演示内容 |
| --- | --- |
| [ASync](ASync) | 异步方法、`Async`/`Await`、任务等待、任务组合和异步结果消费 |
| [Anonymous](Anonymous) | 委托和 Lambda 表达式 |
| [Checked](Checked) | `CHECKED` 与 `UNCHECKED` 算术溢出检查 |
| [Expressions](Expressions) | 类型判断、类型转换、条件成员访问、集合和对象表达式 |
| [Generic](Generic) | 泛型类、泛型约束及后进先出（LIFO）堆栈 |
| [Initiliazers](Initiliazers) | 数组、集合和对象初始值设定项 |
| [LINQ](LINQ) | LINQ 查询表达式、连接、筛选、排序和分组 |
| [Switch](Switch) | `SWITCH` 多分支选择及其与 `DO CASE` 的差异 |
| [Using](Using) | 命名空间引用、静态引用和 `BEGIN USING` 生命周期管理 |
| [Var](Var) | 隐式局部变量声明与类型推断 |
| [Yield](Yield) | 迭代器、`YIELD RETURN`、`YIELD BREAK` 和枚举器用法 |

## 开发环境

- 具有 X# 项目支持的 Visual Studio 版本
- X# 3.1 及对应的 Visual Studio 扩展
- .NET Framework 4.7
- NuGet 支持，以还原仓库引用的 XSharp 包

打开根目录中的 `Examples.sln` 可一次加载所有示例项目。

## 生成和运行

1. 使用 Visual Studio 打开 `Examples.sln`。
2. 根据提示还原 NuGet 包。
3. 选择 `Debug` 配置和任意 CPU 平台。
4. 生成解决方案或直接运行目标示例。

也可以在 Windows 的 Visual Studio 开发人员命令提示符中运行：

```cmd
msbuild Examples.sln /restore /p:Configuration=Debug /p:Platform="Any CPU"
```

每个示例都是独立控制台应用，入口方法通常位于 `Start` 函数中。项目输出位于各自目录的 `bin\Debug` 或 `bin\Release` 目录。

## 仓库结构

```text
Examples.sln             Visual Studio 示例解决方案
test.vh                  测试包含文件
ASync/                  异步编程示例
Anonymous/              委托与 Lambda 示例
Checked/                溢出检查示例
Expressions/            表达式示例
Generic/                泛型示例
Initiliazers/           初始值设定项示例
LINQ/                   LINQ 示例
Switch/                 SWITCH 示例
Using/                  Using 示例
Var/                    Var 与局部变量示例
Yield/                  迭代器示例
```

每个示例目录通常包含：

- 一个以 `.prg` 为扩展名的示例源码文件
- 一个 `.xsproj` 项目文件
- 一个 `packages.config` 包配置文件
- 一个 `Properties\AssemblyInfo.prg` 稳定集信息文件

## VFP 方言适配说明

转换时以保留示例意图为主，并根据 VFP 方言的语法和编译器限制进行必要调整：

- 在适合的场景中使用 VFP 风格的 `LOCAL`、`FOR EACH`、`IF / ELSEIF / ENDIF` 和 `SWITCH` 等语法。
- 部分使用 `?!*` 注释标记保留了原始写法或当前暂不启用的替代语法，方便对照学习。
- 某些 X# Core 方言可直接使用的表达式在 VFP 方言中会触发编译或运行时兼容问题；仓库中会保留注释说明，并改用等价的 VFP 方言写法。
- 异步示例中的 `.NET` 事件订阅会避开可能触发动态绑定异常的写法。

具体兼容处理应以示例源码中的注释为准。

## 上游项目

原始示例来自 X# 官方公共仓库：

- [X-Sharp/XSharpPublic](https://github.com/X-Sharp/XSharpPublic)
- [X# Samples 源目录](https://github.com/X-Sharp/XSharpPublic/tree/main/src/Samples)

本仓库专注于展示和验证 X# 的 **FoxPro/VFP 方言** 使用方式；若要了解各方言共有的原始实现，请直接对照上游仓库。

## 许可证

请同时遵守上游 X-Sharp/XSharpPublic 仓库的许可证条款。本仓库中的适配修改不改变上游示例原有的版权归属。
