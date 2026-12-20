//
// 本项目集中演示 X# 中异步任务的基本使用方式和调用流程：
// 调用方启动异步操作后可以继续执行其他代码，并在任务完成时接收结果。
// 示例同时覆盖网络文件下载、下载进度事件、多线程输出，以及异步数值计算结果
// 返回主程序后的校验和后续处理。AsyncSum.prg 包含独立的异步累加计算示例。
//
// 此示例演示如何调用异步任务并等待其完成
// 异步任务的结果（此例中为已下载文件的大小）
// 会在任务完成后变为可用
// 调用代码（Start() 函数）无需等待异步任务
// 完成。这就是在 TestClass.DoTest() 的结果之前会先打印第 2 行的原因
// 此示例还演示了事件并显示线程 ID。您可以看到 DownloadFileTaskAsync() 方法
// 启动多个线程，将网页文档分成多块下载。
// 注意：在 X# FoxPro 方言中，使用冒号访问 .NET 事件可能会触发动态绑定。
// 事件只能通过 += 或 -= 订阅/取消订阅，不能读取其值；动态绑定读取事件时会抛出
// RuntimeBinderException。因此，下面通过反射调用 AddEventHandler() 完成事件订阅。

Using System
Using System.Threading.Tasks

Function Start() As Void
    ? "1. 正在调用长时间运行的进程"
    TestClass.DoTest()
    ? "2. 处理过程中应打印此行"
    ? "4. 启动异步累加示例"
    Local SumTask As Task<Decimal>
    SumTask = AsyncSumDemo.CalculateSumAsync()
    // Start() 是调用层：先取得 Task，再注册完成回调，不阻塞当前线程。
    SumTask.ContinueWith(Action<Task<Decimal>>{ OnSumCompleted })
    // 仅用于保持示例进程存活。若标准输入被重定向（例如自动化测试），ReadKey() 会失败；
    // 此时应改用 Console.Read()，或在调试器中直接运行程序。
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
        WebClient = System.Net.WebClient{}
        // 不直接写 WebClient:DownloadProgressChanged += ...：在当前 X# 版本和 FoxPro
        // 方言下，该写法会被编译成动态事件访问，并在运行时尝试读取事件值。
        // 通过反射取得 EventInfo，再调用 AddEventHandler，可明确执行 .NET 的订阅操作。
        WebClient.GetType().GetEvent("DownloadProgressChanged").AddEventHandler(WebClient, System.Net.DownloadProgressChangedEventHandler{ OnDownloadProgress })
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
        
