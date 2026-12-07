# PaddleOCR 项目概览

## 项目简介

本项目是一个基于 PaddleOCR 的光学字符识别（OCR）工具集，支持图像和 PDF 文档的文本识别。项目利用百度开源的 PaddleOCR 技术，提供高性能的文本检测和识别功能，支持多种语言和设备（CPU/GPU）。

## 项目结构

```
.
├── check_gpu.py           # GPU 可用性检查工具
├── check_models.py        # 模型下载状态检查工具
├── create_sample.py       # 创建示例图像文件
├── IFLOW.md               # 项目文档（当前文件）
├── init_ocr.py            # PaddleOCR 初始化脚本
├── ocr_demo.py            # 图像 OCR 演示脚本
├── pdf_ocr.py             # PDF 文档 OCR 处理脚本
├── README.md              # 项目说明文档
├── requirements_v2.txt    # 依赖包列表（简化版）
├── requirements.txt       # 依赖包列表（完整版）
├── sample.jpg             # 示例图像文件
├── test_init.py           # 初始化测试脚本
└── test_ocr.py            # OCR 功能测试脚本
```

## 功能特性

### 1. 图像 OCR 识别
- 支持多种图像格式（JPG, PNG 等）
- 自动文本检测与识别
- 支持倾斜文本识别
- 多语言支持（默认英文）

### 2. PDF 文档 OCR
- 将 PDF 页面转换为图像
- 对每个页面执行 OCR 识别
- 结果汇总输出到文本文件
- 支持高分辨率转换以提高识别精度

### 3. 设备支持
- 自动检测 GPU 可用性
- GPU 加速（CUDA 支持）
- CPU 模式兼容性
- 自动设备选择

### 4. 模型管理
- 首次运行时自动下载模型
- 模型缓存管理
- 模型状态检查

## 安装与配置

### 环境要求
- Python 3.11 (根据 .python-version 文件)
- 支持 CUDA 的 GPU（可选，用于加速）
- 足够的存储空间（模型文件约几百MB）

### 安装步骤

1. 安装依赖包：
   ```bash
   pip install -r requirements.txt
   ```

2. 准备图像文件：
   - 使用现有的 `sample.jpg` 文件
   - 或运行 `python create_sample.py` 创建示例文件
   - 或将您的图像文件命名为 `sample.jpg`

### 依赖说明

- `paddlepaddle-gpu`: PaddlePaddle 深度学习框架（GPU 版本）
- `paddleocr`: 百度开源的 OCR 工具包
- `PyMuPDF`: PDF 处理库（用于 PDF OCR 功能）
- `opencv-python`: 图像处理库（部分脚本使用）

## 使用说明

### 基本图像 OCR

运行图像 OCR 演示：
```bash
python ocr_demo.py
```

### PDF 文档 OCR

处理 PDF 文件并保存结果：
```bash
python pdf_ocr.py document.pdf output.txt
```

### 设备检查

检查 GPU 可用性：
```bash
python check_gpu.py
```

检查模型下载状态：
```bash
python check_models.py
```

### 初始化

首次运行前可以预初始化：
```bash
python init_ocr.py
```

## 核心脚本详解

### ocr_demo.py
主要的图像 OCR 演示脚本，展示了 PaddleOCR 的基本用法：
- 初始化 PaddleOCR 实例
- 加载图像文件
- 执行 OCR 识别
- 输出识别结果

### pdf_ocr.py
PDF 文档 OCR 处理脚本：
- 将 PDF 页面转换为高分辨率图像
- 对每个页面执行 OCR
- 汇总所有页面结果
- 保存到文本文件

### check_gpu.py
设备检查工具：
- 检查 PaddlePaddle 版本
- 检测 GPU 可用性
- 显示当前设备信息

### check_models.py
模型状态检查工具：
- 检查模型文件是否已下载
- 验证 PaddleOCR 导入状态
- 提供模型下载建议

### init_ocr.py
初始化脚本：
- 预下载 PaddleOCR 模型
- 显示初始化进度
- 处理首次运行的长等待时间

## 开发与测试

### 测试脚本

- `test_ocr.py`: 简单的 OCR 功能测试
- `test_init.py`: 初始化功能测试（带超时）

### 开发实践

1. 首次运行注意事项：
   - 首次运行会自动下载模型文件，可能需要几分钟时间
   - 建议先运行 `python check_models.py` 检查模型状态
   - 可以使用 `python init_ocr.py` 预先下载模型

2. 性能优化：
   - 使用 GPU 可显著提高处理速度
   - 运行 `python check_gpu.py` 确认 GPU 可用性
   - 对于大文件，考虑分批处理

3. 故障排除：
   - 模型下载失败：检查网络连接，重试几次
   - 内存不足：使用 CPU 模式或减小图像分辨率
   - 图像识别不准确：确认图像质量和格式

## 扩展功能

### 自定义图像处理
可以根据需要修改 `ocr_demo.py` 中的图像路径参数来处理不同的图像文件。

### 批量处理
可以基于 `pdf_ocr.py` 的逻辑开发批量图像处理功能。

### 多语言支持
可以通过修改 PaddleOCR 初始化参数来支持其他语言：
```python
ocr = PaddleOCR(use_angle_cls=True, lang='ch')  # 中文支持
```

## 注意事项

1. 首次运行时模型下载可能需要较长时间，请耐心等待
2. GPU 模式需要 CUDA 兼容的显卡
3. 处理大文件时可能需要较多内存
4. 确保图像文件格式正确且可访问