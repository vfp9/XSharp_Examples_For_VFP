Using System
Using System.Collections.Generic
Using System.Linq
Using System.Text


Function Start() As Void
    Local oList As List<Int>
    *!* 下一行创建集合，并向其中添加 5 个元素。
    *!* 注意这里使用了两对花括号：
    *!* 第一对调用 List<> 类的默认构造函数。
    *!* 第二对花括号包围集合中的初始值。
    ? "集合初始值设定项:"
    ?
    oList := List<Int>{} {1,2,3,4,5}
    
    For Each Var i In oList
        ? i
    Endfor
    
    Var oCompass = List<String>{}{"North", "East", "South", "West"}
    
    For Each Var sDirection In oCompass
        ? sDirection
    Endfor
    
    Wait
    
    *!* 下面是对象初始化器的示例。
    *!* 注意：此处对象没有显式调用构造函数。
    *!* 我们直接给对象的属性赋值。
    *!* 此用法要求属性必须具有可访问的公共属性。
    *!* 这里同样使用了两对花括号：
    *!* 第一对调用 Person 类的默认构造函数。
    *!* 第二对花括号包围属性名称与属性值组成的初始化列表。
    
    ? "对象初始值设定项："
    Var oPerson = Person{}{FirstName = "John", LastName = "Smith"}
    
    ? oPerson.Name
    Wait
    
    *!* 将集合初始化器和对象初始化器组合使用。
    Var oPeople = List<Person> {} {;
                                     Person{}{FirstName = "John", LastName = "Smith"}, ;
                                     Person{}{FirstName = "Jane", LastName = "Doe"} ;
                                   }
                                
    ? "集合与对象初始值设定项："
    For Each Var oP In oPeople
        ? oP.Name
    Endfor
    
    Wait
End Function

Public Class Person
    Property FirstName  As String Auto
    Property LastName   As String Auto
    Property Name		As String Get FirstName + " " + LastName
End Class
