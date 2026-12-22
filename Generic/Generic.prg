Using System.Collections.Generic
Using Static System.Console

/// <summary>
/// 堆栈示例 - 作者：Robert van der Hulst
/// 此示例展示了现在可以使用 X# 创建泛型类！
/// 注意：请使用 /AZ 选项进行编译。
/// </summary>
Function Start As Void
    Local oStack As Stack<Int>
    Local i      As Long

    Try
        oStack = Stack<Int>{25}

        WriteLine("已创建包含 {0} 个项的栈", oStack.Capacity)
        WriteLine("正在压入 10 个项")

        For i = 1 To 10
            oStack.Push(i)
        Endfor

        WriteLine("正在从栈中弹出元素直到栈为空")
        i = 0

        Do While oStack.Size > 0
            i += 1
            WriteLine(oStack.Pop())
        Enddo

        WriteLine("已从栈中弹出 {0} 个项",i)
        WriteLine("键入 Enter")
        ReadLine()
        WriteLine("下一行会从空栈中弹出，并引发异常。")
        ReadLine()
        WriteLine(oStack.Pop())
    Catch e As Exception
        WriteLine("捕获到异常：{0}", e.Message)
    End Try

    WriteLine("键入 Enter 退出")
    ReadLine()
    Return


/// <summary>
/// 固定容量的后进先出（LIFO）泛型堆栈。
/// <para>T 只能是值类型，例如 Int、Long 和其他结构。</para>
/// <para>数据保存在数组中，Push 从栈顶加入元素，Pop 从栈顶移除元素。</para>
/// </summary>
Class Stack<T>  Where T Is Struct
    /// <summary>保存栈中元素的数组；数组下标 0 到 Capacity-1 可作为存储空间。</summary>
    Protect _Items 		As T[]
    /// <summary>当前栈中元素的数量，同时表示下一个元素应写入或读取的位置。</summary>
    Protect _Size 		As Int
    /// <summary>栈最多可容纳的元素数量，创建后不会改变。</summary>
    Protect _Capacity 	As Int

    /// <summary>获取当前栈中元素的数量。</summary>
    /// <returns>已存入的元素个数，范围从 0 到 Capacity。</returns>
    Property Size 		As Int Get _Size

    /// <summary>获取创建栈时指定的最大容量。</summary>
    /// <returns>栈能够容纳的最大元素数量。</returns>
    Property Capacity 	As Int Get _Capacity

    /// <summary>
    /// 使用默认容量 100 创建堆栈。
    /// Self(100) 调用下面的带容量参数构造函数，由它统一初始化容量、数组和元素数量。
    /// 若要更改无参构造函数创建的堆栈容量，只需修改此处的 100。
    /// </summary>
    /// <remarks>
    /// 启用 /vo5 时，无参数构造函数会采用旧式规则：调用时可以传入参数，
    /// 方法内部也可以检查和读取这些参数（类似 VFP 中用 PCOUNT() 检查参数个数）。
    /// 因此，X# 不允许它与下面的带参数构造函数同时作为重载，否则会报 XS9126。
    /// 这是为了兼容 Visual Objects/Clipper 的规则，不是 VFP 方言必须启用的选项。
    /// </remarks>
    Constructor()
        Self(100)
    End Constructor


    /// <summary>使用指定容量创建堆栈并初始化内部数组。</summary>
    /// <param name="nCapacity">栈的最大容量；正数时数组中可容纳相同数量的元素。</param>
    Constructor(nCapacity As Int)
        _Capacity := nCapacity
        _Items := T[]{nCapacity}
        _Size  := 0
        Return
    End Constructor

    /// <summary>
    /// 将一个元素压入栈顶。
    /// 栈中元素较少时，元素会写入下一个空闲数组位置，然后元素数量加 1。
    /// </summary>
    /// <param name="item">要压入栈中的值类型元素。</param>
    /// <exception cref="StackOverFlowException">当栈已满且仍尝试压入元素时抛出。</exception>
    Public Method Push( item As T) As Void
        If _Size >= _Capacity
            Throw StackOverFlowException{}
        Endif

        _Items[_Size] := item
        _Size++

        Return
    End Method

    /// <summary>
    /// 从栈顶移除并返回一个元素。
    /// 此实现先减少元素数量，再检查栈中是否确实存在元素。
    /// 由于 Size 表示栈顶位置，新的 Size 值正好是最后一个元素的数组下标。
    /// </summary>
    /// <returns>栈顶元素。栈越空越先弹出较晚压入的元素。</returns>
    /// <exception cref="Exception">当调用 Pop 时栈为空时抛出，并将栈内元素数量重置为 0。</exception>
    Public Method Pop( ) As T
        _Size--

        If _Size >= 0
            Return _Items[_Size]
        Else
            _Size := 0
            Throw Exception{"无法从空栈中弹出"}
        Endif
    End Method
End Class
