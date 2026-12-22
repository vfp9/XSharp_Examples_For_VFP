Using System.Collections.Generic

/// <summary>
/// 此示例展示了各种新的表达式格式
/// </summary>
Function Start() As Void
    *!* 下面的语句并没有错误，仅仅是为了使用更符合 VFP 的语法而注释掉
    *!* Var oNone   = Person{"No", "Parent"}
    Var oNone = CreateObject("Person", "No", "Parent")

    For Each Var oValue In GetList()
        If oValue Is String						    && 值是否为指定类型
            ? (String) oValue

        Elseif oValue Is Int
            ? (Int) oValue

        Elseif oValue Is Datetime
            ? (Datetime) oValue

        Elseif oValue Is Person
            Local oPerson As Person
            oPerson = (Person) oValue
            ? oPerson.FirstName, oPerson.LastName
            
            *!* 下面的语句是 X# 的 Default 表达式赋值语法，表示如果 oPerson.Parent 为 Null_object，则将 oNone 赋值给 oPerson，否则将 oPerson.Parent 赋值给 oPerson
            *!* 但是在 VFP 方言中会出现错误：https://github.com/X-Sharp/XSharpPublic/issues/2305
            *!* 因此暂时注释掉，改用 if...endif 语句来规避该问题
            *!* oPerson = oPerson.Parent Default oNone

            If oPerson.Parent == Null		&& Default 表达式赋值触发 XS0131；此处用条件判断规避该问题
                oPerson = oNone
            Else
                oPerson = oPerson.Parent
            Endif

            ? "Parent: ", oPerson.FirstName, oPerson.LastName
        Endif
    Endfor

    Local oEmptyPerson As Person
    Local sName        As String

    oEmptyPerson = GetAPerson()
    sName	     = oEmptyPerson?.FirstName			&& 条件访问：即使 Person 为 Null_object，也不会发生崩溃

    ? sName Default "None"

    Console.ReadLine()
    Return
End Function

Function GetList() As List<Object>
    Var aList = List<Object>{}

    aList.Add(DateTime.Now)
    aList.Add("abcdefg")
    aList.Add(123456)

    Var oPerson = Person{"John", "Doe"}

    aList.Add(oPerson)

    Var oChild = Person{"Jane", "Doe"}

    oChild.Parent = oPerson
    aList.Add(oChild)

    Return aList
End Function

Class Person
    Export FirstName	As String
    Export LastName		As String
    Export Parent		As Person

    Constructor(First As String, Last As String)
        FirstName	= First
        LastName	= Last
    End Constructor
End Class

Function GetAPerson() As Person
    Return Null
End Function
