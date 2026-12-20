Using System.Collections.Generic

/// <summary>
/// Yield return 语句允许您编写能够返回值集合的代码，
/// 而无需预先在内存中创建该集合。
/// 编译器会生成能够“记住”您在循环中位置的代码，
/// 并在稍后返回到该位置。
/// </summary>
/// <remarks>枚举并显示 1896 年至 2040 年之间由 GetAllLeapYears 生成的闰年。</remarks>
Function Start As Void
    For Each nYear As Int In GetAllLeapYears(1896, 2040)
        ?  nYear, [年是闰年。]
    Endfor
    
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
            Yield Return lnI        && 生成一个闰年
        Endif
        
        If lnI = 2026
            Yield Exit              && 退出迭代器
        Endif
    Endfor
End Function