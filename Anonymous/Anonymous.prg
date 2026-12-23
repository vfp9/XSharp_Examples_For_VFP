*!* 定义委托类型：接收一个 Real8 参数，并返回一个 Real8 结果。
*!* 函数和 Lambda 都可以赋给符合此签名的委托变量。
Delegate Multiply(x As Real8) As Real8

Function RaiseToFourth(x As Real8) As Real8
    Local result As Real8
    result := x * x
    result := result * result
    Return result
End Function

Function Start As Void
    *!* del 的类型为 Multiply，因此只能保存与该委托签名兼容的方法。
    Local del As Multiply

    *!* 无类型参数的 Lambda：编译器根据委托类型推断参数 e 为 Real8。
    *!* 此 Lambda 接收一个参数 e，并计算 e 的平方。
    del = {e =>  e * e}

    *!* 直接输出委托变量的说明信息。
    ? del
    *!* FoxPro 方言会把 del(1) 按普通函数调用解析，导致“Variable 'del' does not exist”。
    *!* 委托变量必须使用 Invoke() 显式调用。
    *!* https://github.com/X-Sharp/XSharpPublic/issues/2320
    ? del.Invoke(1)
    *!* 调用委托，参数 2 传给 Lambda，返回 4。
    ? del.Invoke(2)

    ? "Lambda with typed parameters"
    *!* 有类型参数的 Lambda：显式声明 e 为 Real8。
    *!* 此 Lambda 接收一个参数 e，并计算 e 的立方。
    del = {e As Real8  =>  e * e * e}

    *!* 调用委托，参数 3 传给 Lambda，返回 27。
    ? del.Invoke(3)
    *!* 调用委托，参数 4 传给 Lambda，返回 64。
    ? del.Invoke(4)

    ? "Anonymous Method Expression"
    *!* 原始代码：del = Delegate(e As Real8) { e = e * e * e * e; Return e }。命名方法可以包含多条语句，并可绕开此方言下匿名方法块的 XS0126 返回类型推断问题。
    *!* https://github.com/X-Sharp/XSharpPublic/issues/2321
    del = RaiseToFourth

    *!* 调用匿名方法，参数 5 传给方法，返回 625。
    ? del.Invoke(5)

    wait
    Return
End Function