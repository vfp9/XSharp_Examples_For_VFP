Using System
Using Static System.Console

/// <summary>
/// XSharp 不仅可以使用 using 语句引用命名空间，
/// 还可以引用静态类，并像调用函数一样调用该类的方法。
/// 以下代码中的 WriteLine 和 ReadKey() 实际上分别解析为 System.Console.WriteLine()
/// 和 System.Console.ReadKey()。
/// 此外，还可以使用 BEGIN USING .. END USING 结构控制变量的生命周期，
/// 在代码块结束时，变量会被自动释放。
/// 此外，函数、类、类方法使用 XML 注释是为了生成文档，类似于 VFP 中的注释块。
/// </summary>
Function Start() As Void
    *!* 以下 WriteLine 和 ReadKey() 实际上分别解析为 System.Console.WriteLine() 和 System.Console.ReadKey()。
    *!* 仅为演示 Using Static 的功能。
    WriteLine("你好，世界！")
    WriteLine("按任意键继续...")
    WriteLine("使用代码块之前")
    WriteLine("------------------")

    *!* 以下代码块中，oTest 变量在代码块结束时会被自动释放。
    Begin Using Var oTest = Test{}
        oTest.DoSomething()
    End Using

    WriteLine("------------------")
    WriteLine("使用代码块之后")
    ReadKey()

/// <summary>
/// Test 类实现了 IDisposable 接口，提供了 Dispose 方法用于释放资源。
/// </summary>
Class Test Implements IDisposable
    /// <summary>
    /// X# 的构造函数在对象创建时会自动调用，可以在其中进行初始化操作。
    /// 类似于 VFP 中的 init 方法。
    /// </summary>
    Constructor()
        Console.WriteLine("Test.Constructor()")
    End Constructor


    Method DoSomething() As Void
        Console.WriteLine("Test.DoSomething()")
    End Method

    /// <summary>
    /// 释放资源的方法。类似于 VFP 中的 destroy 方法。
    /// 实现 <see cref="IDisposable.Dispose"/>。本项目需要关闭 /vo5，
    /// 否则该零参数方法会默认采用 CLIPPER 调用约定，与接口方法不一致并触发 XS9067。
    /// </summary>
    /// <remarks>
    /// 关闭 /vo5 与 FoxPro 方言控制台项目的默认编译设置不同。若启用该选项，
    /// 请为此方法显式指定 STRICT 调用约定；修改项目选项前也应确认其他代码不依赖 VO5 兼容行为。
    /// </remarks>    
    Method Dispose() As Void
        Console.WriteLine("Test.Dispose()")
    End Method

End Class