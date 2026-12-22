Using System.Collections.Generic

/// <summary>
/// Yield return 语句允许您编写能够返回值集合的代码，
/// 而无需预先在内存中创建该集合。
/// 编译器会生成能够“记住”您在循环中位置的代码，
/// 并在稍后返回到该位置。
/// </summary>
/// <remarks>
/// 1. 枚举并显示 GetAllLeapYears 生成的闰年和已取得的元素个数。
/// 2. 代码中的变量命名方式符合 .NET 命名规范，而不是 VFP 的命名规范。这是因为 X# 是强类型语言，变量命名方式应符合 .NET 命名规范。
/// 3. 变量在使用时特意没有像 VFP 那样使用 m. 前缀，尽管 X# 支持 m. 前缀，但不推荐使用。因为 m. 前缀在 VFP 中仅为区别同名变量和表字段。
/// </remarks>
Function Start As Void
    Local count As Int
    *!* 统计变量 count 声明后的初始值为 0，下行代码是为了使代码语法更符合 VFP 习惯。
    *!* 此外，变量初始值为 0 的情况在 X# 3.1 中是如此，不保证之后的版本也是如此。
    count = 0

    *!* For Each 开始枚举后，迭代器才开始执行；每次取得一个元素后，迭代器暂停，直到请求下一个元素。
    *!* 此外，变量 year 未事先声明，这也是 VFP 中常用的变量使用方式。
    For Each year As Int In GetAllLeapYears(1896, 2040)
        *!* 在 VS 中，字符串如果使用方括号括起来，和使用引号所显示的颜色不一致，这应该是 X# 3.1 中 VS 集成的一个 BUG
        *!* https://github.com/X-Sharp/XSharpPublic/issues/2307
        ?  year, [年是闰年。]

        *!* 这里统计的是 For Each 已经取得并处理的元素数，不是预先计算好的集合总数。
        count += 1

        ? [当前已枚举元素个数：], count
    Endfor

    *!* 一个独立的演示 Yield 语法的函数，演示了 Yield Return、Yield Exit、Yield Break 的使用。
    YieldAllUses()

    Wait

    Return
End Function

/// <summary>
/// 按顺序生成 nMin 到 nMax（含）范围内的闰年；循环到 2026 年时提前结束。
/// 调用方逐个枚举结果时，迭代器会从上次暂停的位置继续执行。
/// </summary>
/// <param name="minYear">搜索范围的起始年份（含）。</param>
/// <param name="maxYear">搜索范围的结束年份（含）。</param>
/// <returns>按顺序生成的闰年序列。</returns>
Function GetAllLeapYears(minYear As Int, maxYear As Int) As IEnumerable<Int>
    For i = minYear To maxYear
        *!* 循环变量 i 未事先声明，这也是 VFP 中常用的变量使用方式。
        If i % 4 = 0 And (i % 100 != 0 Or i % 400 = 0)
            *!* 返回当前闰年给调用方，并暂停在此处；下次请求元素时从这里继续执行。
            Yield Return i
        Endif

        If i = 2026
            *!* 到达 2026 年后结束枚举；因此虽然传入上限是 2040，序列不会继续生成后续年份。
            Yield Exit              && 退出迭代器
        Endif
    Endfor
End Function