Using System
Using System.Collections
Using System.Collections.Generic

/// <summary>
/// X# 3.1 迭代器示例（FoxPro 方言）。
/// YIELD 可用于返回 IEnumerable/IEnumerator（含泛型版本）的方法、函数或过程体中。
/// X# 各方言共用此语法。
/// 本文件演示四种 YIELD 语句形式及其允许出现的嵌套语句块。
/// YIELD RETURN 不能出现在 CATCH/FINALLY 中；YIELD BREAK 可以出现在 TRY/CATCH 中，
/// 但不能出现在 FINALLY 中。构造函数、访问器、异步方法、Lambda，或带 REF/OUT/IN
/// 参数的方法不能作为迭代器；UNSAFE 块中也不能使用 YIELD。
/// 此外，代码中使用 // 进行的单行注释，仅为了 VS IDE 中快速切换，并非为了破坏演示对 FoxPro 方言的兼容性。
/// </summary>
Function YieldAllUses() As Void
    Local examples          As YieldExamples
    *!* 暂时注释掉变量声明，避免运行整个示例时触发异常和编译警告。
    *!* Local genericEnumerator As IEnumerator<Int>
    *!* Local enumerator        As IEnumerator

    ? [FUNCTION / IEnumerable<T>：YIELD RETURN 表达式 和 YIELD BREAK]
    For Each Var values In GetEvens(8)
        ? values
    Endfor


    ? [FUNCTION / IEnumerable<T>：YIELD EXIT]
    For Each Var values In GetEvensWithExit(8)
        ? values
    Endfor

    *!* 以下代码用于直接访问 YIELD 返回的 IEnumerator<T>。
    *!* 在 FoxPro 方言和 XSharp 3.1.0 下，MoveNext() 可以正常执行，
    *!* 但读取 Current 会抛出 XSharp.Error: No exported variable。
    *!* 因此暂时注释掉该示例，避免运行整个示例时触发异常。
    *!* https://github.com/X-Sharp/XSharpPublic/issues/2310
    *!* ? [FUNCTION / IEnumerator<T>：泛型枚举器]
    *!* genericEnumerator = GetEvenEnumerator(6)
    *!*
    *!* Do While genericEnumerator.MoveNext()
    *!*     ? genericEnumerator.Current
    *!* Enddo

    ? [临时规避：使用 IEnumerable<T> 和 For Each]
    For Each Var values In GetEvenValues(6)
        ? values
    Endfor

    ? [FUNCTION / IEnumerable：非泛型迭代器]
    For Each Var items In GetObjects()
        ? items
    Endfor

    *!* 与之前的 BUG 相同的原因，直接访问 IEnumerator.Current 会抛出异常。暂时注释掉该示例，避免运行整个示例时触发异常。
    *!* ? [FUNCTION / IEnumerator：非泛型迭代器]
    *!* enumerator = GetObjectEnumerator()
    *!* Do While enumerator.MoveNext()
        *!* ? enumerator.Current
    *!* Enddo

    ? [PROCEDURE 迭代器]
    For Each Var values In ProcedureValues(3)
        ? values
    Endfor

    *!* 下面类实例化的方法是 X# 新增的语法，允许在类中定义迭代器方法。
    *!* 它是正确的，屏蔽是为了使用更贴合 VFP 的语法风格。
    *!* examples = YieldExamples{}
    *!* 下面的代码是使用更贴合 VFP 的语法风格的示例。
    examples = CreateObject("YieldExamples")
    *!* 其实，个人更喜欢使用类实例化的方式，避免使用 CreateObject()，但为了演示 X# 对 VFP 的兼容度，这里使用了 CreateObject() 的示例。

    ? [类 METHOD 迭代器]
    For Each Var values In examples.GetValues(3)
        ? values
    Endfor

    ? [在嵌套语句块中使用 YIELD]
    For Each Var values In NestedContexts(4)
        ? values
    Endfor

    ? [在 TRY/CATCH 中使用 YIELD BREAK]
    For Each Var values In StopInCatch()
        ? values
    Endfor

    Return
End Function

/// <summary>
/// 获取指定范围内的偶数。
/// </summary>
/// <param name="max"></param>
/// <returns></returns>
/// <summary>
/// 调用方法会创建迭代器；调用方逐个请求元素时，方法体才会继续执行。
/// </summary>
Function GetEvens(max As Int) As IEnumerable<Int>
    Local i As Int

    For i = 0 To max
        If i % 2 = 0
            Yield Return i
        Endif
        If i >= 4
            Yield Break
        Endif
    Endfor
End Function

/// <summary>
/// 获取指定范围内的偶数，使用 EXIT 语句结束枚举。
/// </summary>
/// <param name="max"></param>
/// <returns></returns>
/// <summary>
/// EXIT 是 BREAK 的 xBase 风格写法，用于结束枚举，不会产生元素。
/// </summary>
Function GetEvensWithExit(max As Int) As IEnumerable<Int>
    Local i As Int

    For i = 0 To max
        If i >= 4
            Yield Exit
        Endif

        If i % 2 = 0
            Yield Return i
        Endif
    Endfor
End Function

// 以下 IEnumerator<T> 版本会触发 FoxPro 方言下的 Current 访问异常，暂时保留为注释。
// https://github.com/X-Sharp/XSharpPublic/issues/2310
// Function GetEvenEnumerator(max As Int) As IEnumerator<Int>
    // Local i As Int
    //
    // For i = 0 To max
        // If i % 2 = 0
            // Yield Return i
        // Endif
    // Endfor
    //
    // Yield Break
// End Function

// 临时规避：返回 IEnumerable<T>，由 For Each 负责枚举，避免直接读取 IEnumerator<T>.Current。
Function GetEvenValues(max As Int) As IEnumerable<Int>
    Local i As Int

    For i = 0 To max
        If i % 2 = 0
            Yield Return i
        Endif
    Endfor
End Function

Function GetObjects() As IEnumerable
    Yield Return [第一个]
    Yield Return [第二个]
    Yield Break
End Function

// 与之前的 BUG 相同的原因，直接访问 IEnumerator.Current 会抛出异常。暂时注释掉该示例，避免运行整个示例时触发异常。
// Function GetObjectEnumerator() As IEnumerator
    // Yield Return [第一个]
    // Yield Return [第二个]
    // Yield Exit
// End Function

Procedure ProcedureValues(max As Int) As IEnumerable<Int>
    Local i As Int

    For i = 1 To max
        Yield Return i
    Endfor

    Yield Break
End Procedure

Function NestedContexts(max As Int) As IEnumerable<Int>
    Local i             As Int
    Local lockObject    As Object
    Local values        As IEnumerable<Int>
    Local text          As String

    lockObject  = Object{}
    values      = GetEvens(max)
    text        = [迭代器上下文]

    *!* FOR/NEXT、IF 和 FOREACH。
    For i = 0 To max
        If i = 1
            Yield Return i
        Endif
    Endfor

    For Each Value As Int In values
        Yield Return Value
    Endfor

    *!* WHILE 和 REPEAT/UNTIL。
    i = 0
    Do While i < 1
        Yield Return i
        i++
    Enddo

    Repeat
        Yield Return i
        i++
    Until i > 1

    *!* DO CASE 和 SWITCH。
    Do Case
        Case max > 0
            Yield Return max
        Otherwise
            Yield Return 0
    Endcase

    Switch max
        Case 0
            Yield Return 0
        Otherwise
            Yield Return max
    End Switch

    *!* LOCK、SCOPE、USING 和 WITH 语句块。
    Begin Lock lockObject
        Yield Return 10
    End Lock

    Begin Scope
        Yield Return 11
    End Scope

    Begin Using Var disposable = YieldResource{}
        Yield Return 12
    End Using

    With text
        Yield Return 13
    End With

    *!* TRY 块不带 CATCH、但带 FINALLY 时，可以使用 YIELD RETURN。
    Try
        Yield Return 14
    Finally
        *!* FINALLY 用于执行清理操作；此处不包含 YIELD 语句。
        Nop
    End Try

    Yield Break
End Function

Function StopInCatch() As IEnumerable<Int>
    Try
        Throw Exception{[停止迭代器]}
    Catch
        *!* TRY/CATCH 中允许使用 YIELD BREAK；不允许使用 YIELD RETURN。
        Yield Break
    End Try
End Function

Class YieldExamples
    Method GetValues(max As Int) As IEnumerable<Int>
        Local i As Int

        For i = 1 To max
            Yield Return i
        Endfor

        Yield Break
    End Method
End Class

Class YieldResource Implements IDisposable
    /// <summary>
    /// 实现 <see cref="IDisposable.Dispose"/>。本项目需要关闭 /vo5，
    /// 否则该零参数方法会默认采用 CLIPPER 调用约定，与接口方法不一致并触发 XS9067。
    /// </summary>
    /// <remarks>
    /// 关闭 /vo5 与 FoxPro 方言控制台项目的默认编译设置不同。若启用该选项，
    /// 请为此方法显式指定 STRICT 调用约定；修改项目选项前也应确认其他代码不依赖 VO5 兼容行为。
    /// </remarks>
    Method Dispose() As Void
        Return
    End Method
End Class
