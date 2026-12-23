Using System
Using System.Threading.Tasks

/// <summary>
/// 本项目演示 X# 中异步任务的启动、等待和结果处理。
/// Async/Await、Task 继续回调、并行任务组合和同步阻塞等待等消费方式见本项目示例。
/// </summary>
/// <remarks>
/// 本文件还演示网络文件下载、下载进度事件和多线程输出。调用 TestClass.DoTest() 后，
/// Start() 可以继续执行，因此长任务完成之前会先打印后续提示。
/// 同时对比静态异步方法（TestClass.DoTest()）和实例异步方法（先创建对象再调用）。
/// AsyncSum.prg 展示异步累加；AsyncTaskConsumption.prg 用本地延迟任务演示 Await、
/// 将 Task 返回给上层、Task.WhenAll、Task.WhenAny 和 Task.Result。
/// 在 FoxPro 方言中，冒号访问 .NET 事件可能触发动态绑定并在读取事件值时抛出
/// RuntimeBinderException；因此下载进度事件通过反射调用 AddEventHandler() 订阅。
/// </remarks>
Function Start() As Void
    ? "1. 正在调用长时间运行的进程"

    *!* DoTest() 声明为静态异步方法，属于 TestClass 类型本身，不依赖对象实例，
    *!* 因此可以直接用 TestClass.DoTest() 调用，无需先创建 TestClass 对象。
    TestClass.DoTest()
    ? "2. 处理过程中应打印此行"

    *!* 继续执行后续代码，等待异步任务完成时，主线程不会被阻塞。
    *!* 正式程序中，若需要等待异步任务完成，可在调用方使用 Await 或 Task.Wait() 等待。
    wait

    ? "3a. 通过实例调用非静态异步方法"
    // 非静态方法属于对象实例，先创建对象，再通过对象调用。
    // 与上面的 TestClass.DoTest() 不同，这里不能直接写 InstanceAsyncWorker.CalculateValueAsync()。
    Local worker As InstanceAsyncWorker
    Local instanceTask As Task<Int64>
    Local instanceContinuation As Action<Task<Int64>>
    worker = InstanceAsyncWorker{}
    instanceTask = worker.CalculateValueAsync()
    instanceContinuation = {completedTask => OnInstanceTaskCompleted(completedTask)}
    instanceTask.ContinueWith(instanceContinuation)

    wait

    ? "4. 启动异步累加示例"
    Local SumTask As Task<Decimal>
    Local SumContinuation As Action<Task<Decimal>>
    SumTask = AsyncSumDemo.CalculateSumAsync()
    // ContinueWith 在任务完成后调用回调；此处读取 Result 时任务已完成，不会等待未完成任务。
    SumContinuation = {completedTask => OnSumCompleted(completedTask)}
    SumTask.ContinueWith(SumContinuation)

    wait

    ? "5. 演示其他异步任务消费方式"
    Local ConsumptionTask As Task<Int>
    Local ConsumptionContinuation As Action<Task<Int>>
    ConsumptionTask = AsyncTaskConsumptionDemo.DemonstrateAsync()
    ConsumptionContinuation = {completedTask => OnConsumptionExamplesCompleted(completedTask)}
    ConsumptionTask.ContinueWith(ConsumptionContinuation)

    // 仅用于保持控制台示例进程存活，让异步回调有机会执行。
    // 若标准输入被重定向，ReadKey() 可能失败；可改用 Console.Read() 或直接在调试器中运行。
    Console.ReadKey()

Function OnSumCompleted(Task As Task<Decimal>) As Void
    Local result As Decimal
    Local expected As Decimal
    Local average As Decimal

    // 这里已经回到主程序的调用层；结果通过 Task.Result 返回并进行后续业务处理。
    result := Task.Result
    expected := Decimal.Parse("50000000005000000000")
    average := result / 10000000000

    ? "异步累加任务已完成，主程序已收到结果"
    ? "总和：" + result.ToString()
    ? "结果校验：" + Iif(result == expected, "正确", "错误")
    ? "平均值：" + average.ToString()
    Return

Function OnConsumptionExamplesCompleted(Task As Task<Int>) As Void
    If Task.IsFaulted
        ? "异步消费方式示例发生错误：" + Task.Exception.ToString()
    Else
        ? "异步消费方式示例已完成"
    Endif
    Return

Function OnInstanceTaskCompleted(Task As Task<Int64>) As Void
    If Task.IsFaulted
        ? "实例异步任务发生错误：" + Task.Exception.ToString()
    Else
        ? String.Format("实例异步任务返回结果：{0}", Task.Result)
    Endif
    Return

Class TestClass
    Static Protect oLock As Object		// 确保对屏幕的写入操作同步

    Static Constructor
        oLock = Object{}

    Async Static Method DoTest() As Void
        Local Size As Int64
        Size = Await LoooongProcess()

        ? "3. 已从长时间运行的进程返回"
        ? Size, " 字节已下载"

    Async Static Method LoooongProcess() As Task<Int64>
        // 使用显式类型，避免 Var 让 WebClient 在事件访问时退化为动态绑定。
        Local WebClient As System.Net.WebClient
        WebClient = CreateWebClient()
        Var FileName = System.IO.Path.GetTempPath() + "temp.txt"
        WebClient.Credentials = System.Net.CredentialCache.DefaultNetworkCredentials

        // 等待下载任务完成；下载期间由 DownloadProgressChanged 事件报告进度。
        Await WebClient.DownloadFileTaskAsync("https://www.baidu.com", FileName)

        Var dirInfo      = System.IO.DirectoryInfo{System.IO.Path.GetTempPath()}
        Var Files        = dirInfo:GetFiles("temp.txt")

        If Files.Length > 0
            ? "正在打开文件 ", FileName
            System.Diagnostics.Process.Start(FileName)
            Return Files[1].Length
        Endif

        Return 0

    Static Method CreateWebClient() As System.Net.WebClient
        Local WebClient As System.Net.WebClient
        Local ProgressHandler As System.Net.DownloadProgressChangedEventHandler
        WebClient = System.Net.WebClient{}
        // 不直接写 WebClient:DownloadProgressChanged += ...：在当前 X# 版本和 FoxPro
        // 方言下，该写法会被编译成动态事件访问，并在运行时尝试读取事件值。
        // 通过显式委托和反射调用 AddEventHandler，完成 .NET 事件订阅。
        ProgressHandler = Delegate(sender As Object, eventArgs As System.Net.DownloadProgressChangedEventArgs) { OnDownloadProgress(sender, eventArgs) }
        WebClient.GetType().GetEvent("DownloadProgressChanged").AddEventHandler(WebClient, ProgressHandler)
        Return WebClient

    Static Method OnDownloadProgress (sender As Object, e As System.Net.DownloadProgressChangedEventArgs) As Void
        // 进度事件可能由多个线程触发；锁保证多线程输出不会相互穿插。
        Begin Lock oLock
            If e.TotalBytesToReceive > e.BytesReceived
                ? String.Format("{0,3} % 大小：{1,8:N0} 线程 {2}", 100 * e.BytesReceived / e.TotalBytesToReceive , e.BytesReceived, System.Threading.Thread.CurrentThread.ManagedThreadId)
            Else
                ? String.Format("大小：{0,8:N0} 线程 {1}", e.BytesReceived, System.Threading.Thread.CurrentThread.ManagedThreadId)
            Endif
        End Lock
        Return
End Class

/// <summary>
/// 提供非静态异步方法的示例。调用方必须先创建此类的对象，才能调用实例方法。
/// </summary>
Class InstanceAsyncWorker
    /// <summary>
    /// 模拟异步工作并返回结果，供调用方通过 Task 接收。
    /// </summary>
    Async Method CalculateValueAsync() As Task<Int64>
        Await Task.Delay(500)
        Return 42
    End Method
End Class

/// <summary>
/// 以下代码有bug，暂时不使用
/// https://github.com/X-Sharp/XSharpPublic/issues/2319
/// </summary>
// Class TestClass
	// Static Protect oLock As Object		// To make sure we synchronize the writing to the screen
	// Static Constructor
		// oLock = Object{}
// 
    // Async Static Method DoTest() As Void
        // Local Size As Int64
        // Size = Await LoooongProcess()
        // ? "3. returned from long process"
        // ? Size, " Bytes downloaded"
// 
    // Async Static Method LoooongProcess() As Task<Int64>
        // Var WebClient = System.Net.WebClient{}
        // Var FileName = System.IO.Path.GetTempPath()+"temp.txt"
		// WebClient.DownloadProgressChanged += OnDownloadProgress
        // WebClient.Credentials = System.Net.CredentialCache.DefaultNetworkCredentials
// 
        // Await webClient:DownloadFileTaskAsync("http://google.com", FileName)
        // Var dirInfo      = System.IO.DirectoryInfo{System.IO.Path.GetTempPath()}
        // Var Files        = dirInfo:GetFiles("temp.txt")
        // 
        // If Files.Length > 0
            // ? "Opening file ", FileName
            // System.Diagnostics.Process.Start(FileName)
            // Return Files[1].Length
        // Endif
        // Return 0
// 
	// Static Method OnDownloadProgress (sender As Object, e As System.Net.DownloadProgressChangedEventArgs) As Void
		// Begin Lock oLock
            // If e.TotalBytesToReceive > e.BytesReceived
			    // ? String.Format("{0,3} % Size: {1,8:N0} Thread {2}", 100*e.BytesReceived / e.TotalBytesToReceive , e.BytesReceived, System.Threading.Thread.CurrentThread.ManagedThreadId)
            // Else
			    // ? String.Format("Size: {0,8:N0} Thread {1}", e.BytesReceived, System.Threading.Thread.CurrentThread.ManagedThreadId)
            // Endif
		// End Lock
		// Return
// 
// End Class