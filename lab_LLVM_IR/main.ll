; ModuleID = 'main.sy'
source_filename = "main.sy"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; 声明 SysY 库函数
; getint() 返回一个 i32
declare i32 @getint()
; putch(i32) 无返回值
declare void @putch(i32)

; --- 函数 array_average 的实现 ---
; C 语言原型: int array_average(int arr[], int size)
define i32 @array_average(i32* %arr, i32 %size) {
entry:
  ; 为局部变量 sum 和 i 在栈上分配空间
  %sum = alloca i32
  %i = alloca i32
  
  ; 初始化 sum = 0, i = 0
  store i32 0, i32* %sum
  store i32 0, i32* %i
  
  ; 无条件跳转到循环条件判断
  br label %loop.condition

loop.condition:
  ; 加载 i 的当前值
  %i.val = load i32, i32* %i
  ; 比较 i < size
  %condition = icmp slt i32 %i.val, %size
  ; 如果条件为真，跳转到循环体；否则，跳转到循环结束
  br i1 %condition, label %loop.body, label %loop.end

loop.body:
  ; --- sum = sum + arr[i] ---
  ; 1. 计算 arr[i] 的地址
  %i.val.body = load i32, i32* %i
  %idx = getelementptr i32, i32* %arr, i32 %i.val.body
  ; 2. 加载 arr[i] 的值
  %arr.i.val = load i32, i32* %idx
  ; 3. 加载 sum 的当前值
  %sum.val = load i32, i32* %sum
  ; 4. 执行加法
  %new.sum = add i32 %sum.val, %arr.i.val
  ; 5. 将新值存回 sum
  store i32 %new.sum, i32* %sum
  
  ; --- i = i + 1 ---
  %i.val.inc = load i32, i32* %i
  %new.i = add i32 %i.val.inc, 1
  store i32 %new.i, i32* %i
  
  ; 跳转回循环条件判断
  br label %loop.condition

loop.end:
  ; --- return sum / size ---
  %final.sum = load i32, i32* %sum
  %result = sdiv i32 %final.sum, %size
  ret i32 %result
}

; --- 函数 main 的实现 ---
define i32 @main() {
entry:
  ; 在栈上为局部变量分配空间
  %numbers = alloca [5 x i32]  ; 包含5个i32的数组
  %avg = alloca i32
  %input = alloca i32

  ; --- 初始化数组 numbers ---
  ; numbers[0] = 10
  %idx0 = getelementptr [5 x i32], [5 x i32]* %numbers, i32 0, i32 0
  store i32 10, i32* %idx0
  ; numbers[1] = 20
  %idx1 = getelementptr [5 x i32], [5 x i32]* %numbers, i32 0, i32 1
  store i32 20, i32* %idx1
  ; numbers[2] = 30
  %idx2 = getelementptr [5 x i32], [5 x i32]* %numbers, i32 0, i32 2
  store i32 30, i32* %idx2
  ; numbers[3] = 40
  %idx3 = getelementptr [5 x i32], [5 x i32]* %numbers, i32 0, i32 3
  store i32 40, i32* %idx3
  ; numbers[4] = 50
  %idx4 = getelementptr [5 x i32], [5 x i32]* %numbers, i32 0, i32 4
  store i32 50, i32* %idx4

  ; --- avg = array_average(numbers, 5) ---
  ; 获取数组首地址指针，用于传参
  %arr.ptr = getelementptr [5 x i32], [5 x i32]* %numbers, i32 0, i32 0
  %avg.val = call i32 @array_average(i32* %arr.ptr, i32 5)
  store i32 %avg.val, i32* %avg

  ; --- input = getint() ---
  %input.val = call i32 @getint()
  store i32 %input.val, i32* %input

  ; --- if/else if/else 逻辑 ---
  %loaded.input = load i32, i32* %input
  %loaded.avg = load i32, i32* %avg
  
  ; 比较 input > avg
  %cmp.gt = icmp sgt i32 %loaded.input, %loaded.avg
  br i1 %cmp.gt, label %if.greater, label %if.not.greater

if.greater:
  ; 调用 putch('>')
  call void @putch(i32 62)
  br label %if.end

if.not.greater:
  ; 比较 input < avg
  %cmp.lt = icmp slt i32 %loaded.input, %loaded.avg
  br i1 %cmp.lt, label %if.less, label %if.equal

if.less:
  ; 调用 putch('<')
  call void @putch(i32 60)
  br label %if.end

if.equal:
  ; 调用 putch('=')
  call void @putch(i32 61)
  br label %if.end

if.end:
  ; --- putch('\n') ---
  call void @putch(i32 10)
  
  ; --- return 0 ---
  ret i32 0
}