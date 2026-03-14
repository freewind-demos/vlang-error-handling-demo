// V 语言错误处理示例

// 定义错误类型
struct DivisionError {
    message string
}

fn divide(a int, b int) !int {  // 可能返回错误
    if b == 0 {
        return error(DivisionError{'除数不能为零'})
    }
    return a / b
}

fn try_example() ! {
    // try - 错误时返回
    result := try divide(10, 2)
    println('10 / 2 = ${result}')

    // 这会返回错误
    result2 := try divide(10, 0)
    println('不会执行到这里')
}

// catch - 捕获错误
fn catch_example() {
    result := divide(10, 0) or { 0 }  // 错误时使用默认值
    println('结果: ${result}')

    // 详细错误处理
    result2 := divide(10, 0) or { err ->
        println('捕获错误: ${err}')
        -1
    }
    println('结果2: ${result2}')
}

fn main() {
    try_example() or { err ->
        println('try 示例捕获错误: ${err}')
    }

    println('')
    catch_example()
}
