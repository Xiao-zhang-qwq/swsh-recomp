# SwSh Recomp 中文字体修复包

《宝可梦 剑/盾》静态重编译版（SwSh Recomp）在 Windows 上显示简体中文时，
「请」「选」「择」这类简体专有字会变成 `?`，韩文整片失效。

这不是汉化补丁——游戏自带官方简体中文文本，一个字都不缺。缺的是**字形**。

## 原因

运行时的 `nn::pl`（系统共享字库服务）是空实现，它会拿 `C:/Windows/Fonts/YuGothM.ttc`
（Yu Gothic，日文字体）顶替真机的共享字库。这套日文字库里没有简体专有字，
也没有韩文谚文，所以只有简中和韩文出问题，日文、繁中、英文都正常。

## 安装

1. 双击 `install.bat`
2. 关掉正在运行的 `SwShRecomp.exe`
3. 之后直接双击 `SwShRecomp.exe` 即可

`install.bat` 会做两件事：检查字体文件、把 `LARECOMP_FONT` 写成当前用户的
环境变量（`HKCU\Environment`，不需要管理员权限）。装完之后不再需要任何脚本。

如果游戏里还是旧字体，注销一次再登录，让 Explorer 刷新环境变量。

## 卸载

双击 `uninstall.bat`，删掉这个用户环境变量即可。

## 已知限制

- 韩文仍然不正常：这份字体没有谚文字形，需要另外的韩文字体
- 运行时自己画的输入框，敲进去的生僻字可能显示成 `?`；这不影响存档，
  确认后在游戏内显示正常

## 许可

字体为 **Noto Sans SC**，SIL Open Font License 1.1，允许再分发，见
`fonts/LICENSE-NOTICE.txt`。

**发布前请补一份完整的 `OFL.txt`**：从 Google Fonts 的 Noto Sans SC 下载页
获取，或访问 https://scripts.sil.org/OFL 。本目录里的 LICENSE-NOTICE.txt
只包含版权声明与许可摘要，不是许可全文。

本包不包含任何游戏文件、密钥或任天堂资产。
