Function Start() As Void
    Local d As Dword
    Local n As Int
    
    d = UInt32.MaxValue
    ? "d 的初始值：", d
    
    Begin Unchecked
        // UNCHECKED 块中的算术运算不会因算术转换和运算
        // 而产生溢出异常，无论应用程序是否在全局范围内
        // 启用了溢出检查
        n = (Int)d
        ? "转换后 n 的值：", n
        d ++
        ? "将 d 增加后的值：", d
    End Unchecked
    
    d = UInt32.MaxValue
    
    Begin Checked
        // CHECKED 块中的算术运算始终执行溢出检查，
        // 如果检测到溢出，则抛出异常
        Try
            n = (Int)d
            d ++
        Catch e As Exception
            ? "CHECKED 操作中抛出的异常：", e.Message
        End Try
    End Checked
    
    Wait
    
    Return
End Function