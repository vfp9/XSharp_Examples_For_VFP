//
// 此示例演示一个不涉及网络 I/O 的异步任务：
// 计算从 1 到 10,000,000,000 的整数总和。
//
// 结果必须使用 Decimal 保存：
// 1 + 2 + ... + 10,000,000,000 = 50,000,000,005,000,000,000，
// 该数值超过 Int64 的最大值 9,223,372,036,854,775,807。
//
// 为了展示运算过程，任务被划分为 10 个区间，每个区间包含 10 亿个数。
// 每个区间使用等差数列公式计算，而不是实际执行一百亿次循环；
// 这样既能显示分块进度，又能让示例在短时间内完成。


USING System
USING System.Threading.Tasks

CLASS AsyncSumDemo
    Async Static Method CalculateSumAsync() As Task<Decimal>
        Local total As Decimal
        total = 0

        total += Await CalculateRangeAsync(1, 1000000000, 1)
        total += Await CalculateRangeAsync(1000000001, 2000000000, 2)
        total += Await CalculateRangeAsync(2000000001, 3000000000, 3)
        total += Await CalculateRangeAsync(3000000001, 4000000000, 4)
        total += Await CalculateRangeAsync(4000000001, 5000000000, 5)
        total += Await CalculateRangeAsync(5000000001, 6000000000, 6)
        total += Await CalculateRangeAsync(6000000001, 7000000000, 7)
        total += Await CalculateRangeAsync(7000000001, 8000000000, 8)
        total += Await CalculateRangeAsync(8000000001, 9000000000, 9)
        total += Await CalculateRangeAsync(9000000001, 10000000000, 10)

        Return total

    Async Static Method CalculateRangeAsync(startValue As Decimal, endValue As Decimal, chunkNumber As Int) As Task<Decimal>
        Local chunkTotal As Decimal

        // 模拟每个分块的异步工作阶段；实际项目中这里可替换为 I/O 操作。
        Await Task.Delay(50)
        chunkTotal = (endValue * (endValue + 1) - (startValue - 1) * startValue) / 2

        ? String.Format("已完成第 {0}/10 个区间：{1} - {2}", chunkNumber, startValue.ToString(), endValue.ToString())
        Return chunkTotal
End Class
