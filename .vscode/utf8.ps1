# 统一 VS Code 终端与原生 C 程序的控制台代码页为 UTF-8（65001），解决中文输出/输入乱码
chcp 65001 | Out-Null
$utf8NoBom = [System.Text.UTF8Encoding]::new($false)
[Console]::InputEncoding = $utf8NoBom
[Console]::OutputEncoding = $utf8NoBom
$OutputEncoding = $utf8NoBom
