Using System
Using System.Threading.Tasks

/// <summary>
/// 演示消费异步任务结果的常见方式。
/// </summary>
/// <remarks>
/// 本示例在控制台环境中运行，使用 Task.Delay 模拟异步工作，避免网络和外部服务依赖。
/// ContinueWith 回调方式另见 Async.prg 中对异步累加任务的处理。
/// </remarks>
Class AsyncTaskConsumptionDemo
    /// <summary>
    /// 依次演示 Await、把 Task 返回给上层、WhenAll、WhenAny，以及同步阻塞等待。
    /// 返回的整数仅用于标记示例已完成。
    /// </summary>
    Async Static Method DemonstrateAsync() As Task<Int>
        Local nValue As Int
        Local firstTask As Task<Int>
        Local secondTask As Task<Int>
        Local winnerTask As Task<Int>
        Local values As Int[]
        Local blockingTask As Task<Int>

        // 方式一：在异步方法中 Await 任务，完成后直接取得结果；等待时不会阻塞当前线程。
        nValue = Await AsyncTaskConsumptionDemo.CalculateValueAsync(1, 100)
        ? String.Format("Await 方式取得结果：{0}", nValue)

        // 方式二：中间层直接把 Task 返回给调用方；调用方 Await 后取得最终结果。
        nValue = Await AsyncTaskConsumptionDemo.PassTaskThroughAsync()
        ? String.Format("上层 Await 返回的 Task：{0}", nValue)

        // 方式三：先启动两个任务，再用 WhenAll 等待它们全部完成。
        // 结果按传入任务的顺序排列，而不是按任务完成的先后排列。
        firstTask = AsyncTaskConsumptionDemo.CalculateValueAsync(3, 250)
        secondTask = AsyncTaskConsumptionDemo.CalculateValueAsync(4, 150)
        values = Await Task.WhenAll(firstTask, secondTask)
        ? String.Format("WhenAll 的结果：{0}, {1}", values[1], values[2])

        // 方式四：WhenAny 在任一任务完成时返回该任务；它不会自动取消其他任务。
        firstTask = AsyncTaskConsumptionDemo.CalculateValueAsync(5, 100)
        secondTask = AsyncTaskConsumptionDemo.CalculateValueAsync(6, 300)
        winnerTask = Await Task.WhenAny(firstTask, secondTask)
        ? String.Format("WhenAny 最先完成的结果：{0}", winnerTask.Result)

        // 演示结束前也等待另一个任务，确保其异常也会被观察到，且不遗留后台工作。
        If winnerTask == firstTask
            Await secondTask
        Else
            Await firstTask
        Endif

        // 方式五：Result 会同步阻塞当前线程，直到任务完成。
        // 仅在必须与同步旧代码衔接时考虑；UI 或有同步上下文的程序可能因此死锁。
        blockingTask = AsyncTaskConsumptionDemo.CalculateValueAsync(7, 100)
        ? "正在同步等待任务（当前线程会被阻塞）..."
        nValue = blockingTask.Result
        ? String.Format("Result 阻塞等待取得结果：{0}", nValue)
        Return 0
    End Method

    /// <summary>
    /// 直接返回底层 Task，不额外创建异步状态机；调用方决定何时等待或组合它。
    /// </summary>
    Static Method PassTaskThroughAsync() As Task<Int>
        Return AsyncTaskConsumptionDemo.CalculateValueAsync(2, 100)
    End Method

    /// <summary>
    /// 使用延迟模拟异步工作，并返回计算结果。
    /// </summary>
    Async Static Method CalculateValueAsync(input As Int, delayMilliseconds As Int) As Task<Int>
        Await Task.Delay(delayMilliseconds)
        Return input * 10
    End Method
End Class
