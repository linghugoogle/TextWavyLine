# TextWavyLine

一个 iOS 应用，实现文本波浪线下划线效果。

## 功能特性

- 自定义文本波浪线下划线
- 支持指定文本范围添加波浪线
- 可自定义波浪线颜色、宽度和波形参数
- 基于 NSLayoutManager 实现，性能优异

## 效果展示

<img src="GithubImages/example.jpg" alt="效果图" width="250">

## 核心实现

### WavyLayoutManager

自定义的 NSLayoutManager 子类，负责绘制波浪线：

- `wavyLineColor`: 波浪线颜色
- `wavyLineWidth`: 波浪线宽度
- `waveHeight`: 波浪高度
- `waveWidth`: 波浪宽度

### 主要方法

- `addWavyRange(_:)`: 添加波浪线范围
- `removeWavyRange(_:)`: 移除波浪线范围
- `clearAllWavyRanges()`: 清除所有波浪线

## 使用方法

1. 创建 WavyLayoutManager 实例
2. 设置 NSTextStorage 和 NSTextContainer
3. 创建 UITextView 并关联
4. 调用 `addWavyRange()` 添加波浪线效果

```swift
let layoutManager = WavyLayoutManager()
let textStorage = NSTextStorage()
let textContainer = NSTextContainer()

textStorage.addLayoutManager(layoutManager)
layoutManager.addTextContainer(textContainer)

let textView = UITextView(frame: .zero, textContainer: textContainer)
```

## 系统要求

- iOS 13.0+
- Xcode 12.0+
- Swift 5.0+
