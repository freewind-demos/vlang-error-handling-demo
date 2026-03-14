# V 语言错误处理

## 简介

展示 V 语言的错误处理机制。

## 启动

```bash
v run error.v
```

## 教程

### 定义错误

```v
struct DivisionError {
    message string
}
```

### 可能返回错误的函数

```v
fn divide(a int, b int) !int
```

### 错误处理

```v
// try - 错误时返回
result := try divide(10, 2)

// or - 错误时处理
result := divide(10, 0) or { 0 }
```
