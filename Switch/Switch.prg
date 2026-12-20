//
// SWITCH 语句可替代 DO CASE 语句。
// 两者最大的区别是，表达式（此处为 sDeveloper）只会计算一次，
// 因此相比 DO CASE 语句，SWITCH 语句具有性能优势。
//
Using System.Collections.Generic

Function Start() As Void
    For Each Var sDeveloper In GetDevelopers()
        Switch sDeveloper:ToUpper()
            Case "FABRICE"
                ? sDeveloper, "France"
                
            Case "CHRIS"
                *!* 注意，这里无任何语句，该分支不会执行任何操作。
                *!* 而是继续执行下一个分支。
                *!* 如果该分支为最后一个分支，则会继续执行 Otherwise 分支。

            Case "NIKOS"
                ? sDeveloper, "Greece"
                
            Case "ROBERT"
                ? sDeveloper, "The Netherlands"
                
            Otherwise
                ? sDeveloper, "Earth"
        End Switch
    Endfor
    
    Wait
    
    Return	
End Function
    
Function GetDevelopers As List<String>
    Var aList = List<String>{}
    
    aList.Add("Chris")
    aList.Add("Fabrice")
    aList.Add("Nikos")
    aList.Add("Robert")
    aList.Add("The Roslyn Developers")
    
    Return aList
End Function
    