Using System.Collections.Generic

/// <summary>
/// Yield return 语句允许您编写能够返回值集合的代码，
/// 而无需预先在内存中创建该集合。
/// 编译器会生成能够“记住”您在循环中位置的代码，
/// 并在稍后返回到该位置。
/// </summary>
/// <remarks>枚举并显示 GetAllLeapYears 生成的闰年和已取得的元素个数。</remarks>
Function Start As Void
    Local lnCount As Int
    lnCount = 0

    *!* For Each 开始枚举后，迭代器才开始执行；每次取得一个元素后，迭代器暂停，直到请求下一个元素。
    For Each nYear As Int In GetAllLeapYears(1896, 2040)
        *!* 在 VS 中，字符串如果使用方括号括起来，和使用引号所显示的颜色不一致，这应该是 X# 3.1 中 VS 集成的一个 BUG
        *!* https://github.com/X-Sharp/XSharpPublic/issues/2307
        ?  nYear, [年是闰年。]

        *!* 这里统计的是 For Each 已经取得并处理的元素数，不是预先计算好的集合总数。
        lnCount += 1

        ? [当前已枚举元素个数：], lnCount
    Endfor

    YieldAllUses()

    Wait

    Return
End Function

/// <summary>
/// 按顺序生成 nMin 到 nMax（含）范围内的闰年；循环到 2026 年时提前结束。
/// 调用方逐个枚举结果时，迭代器会从上次暂停的位置继续执行。
/// </summary>
/// <param name="nMin">搜索范围的起始年份（含）。</param>
/// <param name="nMax">搜索范围的结束年份（含）。</param>
/// <returns>按顺序生成的闰年序列。</returns>
Function GetAllLeapYears(nMin As Int, nMax As Int) As IEnumerable<Int>
    Local lnI As Int

    For lnI = nMin To nMax
        If lnI % 4 = 0 And (lnI % 100 != 0 Or lnI % 400 = 0)
            *!* 返回当前闰年给调用方，并暂停在此处；下次请求元素时从这里继续执行。
            Yield Return lnI
        Endif

        If lnI = 2026
            *!* 到达 2026 年后结束枚举；因此虽然传入上限是 2040，序列不会继续生成后续年份。
            Yield Exit              && 退出迭代器
        Endif
    Endfor
End Function