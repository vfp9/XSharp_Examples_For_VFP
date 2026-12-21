
Using System.Collections.Generic

/// <summary>
/// 之所以在语言中加入 VAR 关键字，是因为在许多情况下，
/// 表达式的结果会直接赋给一个局部变量，而表达式本身
/// 已经能够确定该变量的类型。
/// Visual FoxPro 中没有与 X# 的 VAR 完全对应的关键字。最接近的是 LOCAL，它用于声明局部变量，但不会根据赋值表达式推断变量类型。
/// </summary>
Function Start As Void
    *!* 在下一行中，编译器会“知道” today 是 DateTime 类型。
    Var today = System.DateTime.Now
    ? today
    
    *!* 在下一行中，编译器会“知道” text 是 String 类型。
    Var text = Convert.ToString(123)
    ? text
    
    *!* 在下一行中，编译器会“知道” s 是字符串类型。
    For Each Var s In GetList()
        ? s
    Endfor
    
    *!* 还可参见 LINQ/LINQ.prg 中的 LINQ 查询示例，使用 VAR 关键字声明变量,
    *!* 以及 Using/Using.prg 中的 Using Static 示例，使用 VAR 关键字声明变量。

    Wait

    Return
End Function

/// <summary>
/// 创建并返回包含 "abc"、"def" 和 "ghi" 的字符串列表。
/// </summary>
/// <returns>包含三个字符串的列表。</returns>
Function GetList As List<String>
    Var aList = List<String>{}
    
    aList.Add("abc")
    aList.Add("def")
    aList.Add("ghi")

    Return aList
End Function