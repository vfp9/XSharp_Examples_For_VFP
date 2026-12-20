//
// 此示例展示了各种新的表达式格式
//
Using System.Collections.Generic

Function Start() As Void
    Var oNone   = Person{"No", "Parent"}

    For Each Var oValue In GetList()
        If oValue Is String						&& 值是否为指定类型
            ? (String) oValue
            
        Elseif oValue Is Int
            ? (Int) oValue
            
        Elseif oValue Is Datetime
            ? (Datetime) oValue
            
        Elseif oValue Is Person
            Local oPerson As Person
            oPerson = (Person) oValue
            ? oPerson.FirstName, oPerson.LastName

            If oPerson.Parent == Null_object		&& Default 表达式赋值触发 XS0131；此处用条件判断规避该问题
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
    Return Null_object
End Function
