Using System.Collections.Generic
Using System.Linq

/// <summary>
/// 演示 X# 中 LINQ 查询表达式的常用用法，包括连接、筛选、排序和分组。
/// 程序会使用开发人员及国家数据生成多个结果集，并将结果写入控制台。
/// </summary>
Function Start As Void
    Var oDev = GetDevelopers()
    Var oC   = GetCountries()
    *!* LINQ 查询说明：
    *!* - From D In oDev：遍历 oDev 中的每个 Developer，并将当前元素命名为 D。
    *!* - Join C In oC On D.Country Equals C.Name：以内连接方式匹配两个集合。
    *!*   只有 D.Country 与 C.Name 相同时才组成一条结果；双方中不匹配的元素都会被忽略。
    *!* - Orderby D.LastName：按开发人员的姓氏升序排列（默认升序）。
    *!* - SELECT Class {D.Name, D.Country, C.Region}：投影生成只含三个字段的匿名类。
    *!*   匿名类不需要预先声明；这里的字段依次为开发人员姓名、国家名称和所属区域。
    *!* 查询通常采用延迟执行，Foreach 枚举 oAll 时才实际进行连接、排序和投影。
    Var oAll = From D In oDev  ;
               Join C In oC On D.Country Equals C.Name   ;
               Orderby D.LastName  ;
               SELECT Class {D.Name, D.Country, C.Region}	// 匿名类！

    *!* oAll 的类型为 WhereSelectEnumerableIterator<<>f__AnonymousType0<Developer,Country>>。
    *!* 我们更倾向于使用 VAR 关键字！

    *!* 此外，在 FoxPro 方言中，下面的范围变量名与 Developer 类型名相同时会触发 XS0120；
    *!* Core 方言中同一查询可以编译。改用 D 是当前可编译的临时规避方式。
    *!* Var oGreek = From Developer In oDev ;
    *!*              Where Developer.Country == "希腊" ;
    *!*              Orderby Developer.LastName Descending ;
    *!*              SELECT Developer
    *!* https://github.com/X-Sharp/XSharpPublic/issues/2313
    Var oGreek = From D In oDev ;
                 Where D.Country == "希腊" ;
                 Orderby D.LastName Descending ;
                 SELECT D

    *!* oGreek 的类型为 IOrderedEnumerable<Developer>。
    *!* 我们更倾向于使用 VAR 关键字！

    Var oCount = From D In oDev ;
                 Group D By D.Country Into NewGroup ;
                 Orderby NewGroup.Key Select NewGroup

    *!* oCount 的类型为 IOrderedEnumerable<IGrouping<string,Developer>>。
    *!* 我们更倾向于使用 VAR 关键字！

    ? "X# does LINQ!"
    ?
    ?
    ? "所有 X# 开发者（按国家+姓氏排序）："
    ?
    For Each Var oDeveloper In oAll
        ? String.Format("{0}, {1}, {2}", oDeveloper.Name, oDeveloper.Country, oDeveloper.Region)
    Endfor

    ?
    ? "希腊 X# 开发者（按姓氏降序）："
    ?
    For Each oDeveloper As Developer In oGreek
        ? oDeveloper.Name
    Endfor

    ?
    ? "按国家分组的开发者："
    ?

    For Each Var Country In oCount
        ? String.Format("{0} {1} 个开发者", Country.Key, Country.Count())

        For Each Var oDeveloper In Country
            ? String.Format("  {0}", oDeveloper.Name)
        Endfor
    Endfor

    ?
    Wait
End Function

/// <summary>
/// 创建并返回用于 LINQ 示例的开发人员列表。
/// </summary>
/// <returns>包含开发人员姓名和国家信息的列表。</returns>
Function GetDevelopers As IList<Developer>
    *!* 此函数使用集合初始化器初始化开发人员列表，
    *!* 并使用对象初始化器初始化 Developer 对象。
    Var oList = List<Developer>{}{ ;
                                    Developer{}{ FirstName  = "Chris",   LastName = "Pyrgas",        Country = "希腊"},;
                                    Developer{}{ FirstName  = "Robert",  LastName = "van der Hulst", Country = "荷兰"},;
                                    Developer{}{ FirstName  = "Fabrice", LastName = "Foray",         Country = "法国"},;
                                    Developer{}{ FirstName  = "Nikos",   LastName = "Kokkalis",      Country = "希腊"} ;
                                  }
    Return oList
End Function

/// <summary>
/// 创建并返回用于 LINQ 示例的国家列表。
/// 国家信息包括名称和所属区域。
/// </summary>
/// <returns>包含国家名称和区域信息的列表。</returns>
Function GetCountries As IList<Country>
    *!* 此函数使用集合初始化器初始化国家列表。
    *!* 下面的对象初始化器先调用 Country 的无参构造函数创建实例，再给可写属性赋值；
    *!* 这里不是向构造函数传参，也不要求属性必须声明为 Auto，只有可访问的 SET 就可以初始化。
    Var oList = List<Country>{}{ ;
                                    Country{} {Name = "希腊", 	Region = "欧洲东南部"},;
                                    Country{} {Name = "法国", 	Region = "西欧"},;
                                    Country{} {Name = "荷兰", 	Region = "西北欧"} ;
                                }
    Return oList
End Function

/// <summary>
/// 表示参加 LINQ 示例的开发人员及其个人和所属国家信息。
/// </summary>
Class Developer
    /// <summary>开发人员的姓名，由名字和姓氏组合而成。</summary>
    Property Name 		As String Get FirstName + " " + LastName
    /// <summary>开发人员的名字。</summary>
    Property FirstName 	As String Auto
    /// <summary>开发人员的姓氏。</summary>
    Property LastName 	As String Auto
    /// <summary>开发人员所在国家的名称。</summary>
    Property Country 	As String Auto
End Class

/// <summary>
/// 表示用于 LINQ 示例的国家及其所属区域。
/// </summary>
Class Country
    /// <summary>国家名称。</summary>
    Property Name 		As String Auto
    /// <summary>国家所属的地理区域。</summary>
    Property Region 	As String Auto
End Class

