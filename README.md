# C 语言开发环境说明

项目根目录：`D:\workspace\code\c`（VS Code 请用「文件 -> 打开文件夹」打开此目录）

## 目录结构

```text
D:\workspace\code\c\
├── src\                        # 所有 .c / .h 源代码放这里
│   └── hello.c                 # 示例程序（含中文输出、C17 与 math 库验证）
├── build\                      # 编译产物（.exe），全部集中在这
│   └── hello.exe
├── .gitignore                  # 忽略 build/、cmake-build-*/ 及编译产物
└── .vscode\                    # VS Code 配置（C17 + UTF-8）
    ├── tasks.json              # 编译与运行任务（产物统一输出 build\）
    ├── launch.json             # F5 调试（调用 gdb 读取 build\ 下的 exe）
    ├── c_cpp_properties.json   # IntelliSense（gcc + c17）
    ├── settings.json           # 编码 / 终端 UTF-8 / CMake 路径 / 关闭调试快捷按钮
    └── utf8.ps1                # 终端 UTF-8 编码脚本
```

## 用法

- **编译**：`Ctrl+Shift+B` → 默认任务「C/C++: gcc 编译当前文件 (debug)」，exe 生成在 `build\`
- **调试**：`F5` → 选「gcc 调试当前文件」（或「gcc 调试全部源文件」）
- **多文件**：所有 `.c` 放 `src\`，用「C/C++: gcc 编译全部源文件 (debug)」，输出 `build\main.exe`
- **运行**：`Ctrl+F5`（或 `Ctrl+Shift+P` → `Tasks: Run Task` → 「运行当前文件」），在 C / C++ 文件中均有效
- **CMake 项目**：若后续课程使用 `CMakeLists.txt`，VS Code 已安装 `CMake Tools` 扩展并指向 MinGW-w64 的 `cmake.exe`，打开含 `CMakeLists.txt` 的文件夹即可使用

## 注意

1. 新建源文件请放在 `src\` 里，不要放在根目录。
2. 不要使用编辑器右上角的 ▶ 按钮或「生成和调试活动文件」——它们会绕过 `tasks.json`，把 `.exe` 生成到源文件旁边。
3. 可执行文件名取自源文件名：`src\foo.c` → `build\foo.exe`。

## 环境组成

| 组件 | 位置 / 版本 |
|---|---|
| VS Code | `D:\workspace\Microsoft VS Code` |
| C/C++ 扩展 | `ms-vscode.cpptools` |
| CMake 扩展 | `ms-vscode.cmake-tools` |
| GCC | `D:\workspace\mingw64\bin\gcc.exe`（16.2.0，默认 C17） |
| GDB | `D:\workspace\mingw64\bin\gdb.exe`（18.1） |
| CMake | `D:\workspace\mingw64\bin\cmake.exe`（4.4.4） |
