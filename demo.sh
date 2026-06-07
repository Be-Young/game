#!/bin/bash

# 修仙RPG游戏演示脚本

echo "=========================================="
echo "修仙RPG像素风休闲小游戏 - 演示脚本"
echo "=========================================="

# 检查Xcode是否安装
if ! command -v xcodebuild &> /dev/null; then
    echo "错误：未安装Xcode"
    echo "请先安装Xcode，然后重新运行此脚本"
    exit 1
fi

# 检查项目是否存在
if [ ! -f "XiuxianRPG.xcodeproj/project.pbxproj" ]; then
    echo "错误：未找到Xcode项目文件"
    echo "请确保在正确的目录中运行此脚本"
    exit 1
fi

echo "1. 检查项目结构..."
if [ -d "XiuxianRPG" ]; then
    echo "   ✓ 项目目录存在"
else
    echo "   ✗ 项目目录不存在"
    exit 1
fi

echo "2. 检查Swift文件..."
swift_files=$(find XiuxianRPG -name "*.swift" | wc -l)
echo "   ✓ 找到 $swift_files 个Swift文件"

echo "3. 检查项目配置..."
if [ -f "XiuxianRPG.xcodeproj/project.pbxproj" ]; then
    echo "   ✓ Xcode项目配置存在"
else
    echo "   ✗ Xcode项目配置不存在"
    exit 1
fi

echo "4. 检查资源文件..."
if [ -d "XiuxianRPG/Assets.xcassets" ]; then
    echo "   ✓ 资源目录存在"
else
    echo "   ✗ 资源目录不存在"
    exit 1
fi

echo "5. 检查界面文件..."
if [ -f "XiuxianRPG/Main.storyboard" ]; then
    echo "   ✓ 主界面文件存在"
else
    echo "   ✗ 主界面文件不存在"
    exit 1
fi

echo "6. 检查文档文件..."
doc_files=$(find . -name "*.md" | wc -l)
echo "   ✓ 找到 $doc_files 个文档文件"

echo "7. 检查测试文件..."
if [ -f "XiuxianRPG/GameManagerTests.swift" ]; then
    echo "   ✓ 测试文件存在"
else
    echo "   ✗ 测试文件不存在"
    exit 1
fi

echo "8. 检查Git状态..."
if [ -d ".git" ]; then
    echo "   ✓ Git仓库已初始化"
    git_status=$(git status --porcelain | wc -l)
    if [ $git_status -eq 0 ]; then
        echo "   ✓ 工作目录干净"
    else
        echo "   ⚠ 工作目录有未提交的更改"
    fi
else
    echo "   ✗ Git仓库未初始化"
    exit 1
fi

echo "9. 项目统计..."
total_files=$(find . -type f | wc -l)
total_lines=$(find . -name "*.swift" -exec cat {} \; | wc -l)
echo "   ✓ 总文件数：$total_files"
echo "   ✓ 总代码行数：$total_lines"

echo "10. 项目结构..."
echo "    XiuxianRPG/"
echo "    ├── XiuxianRPG.xcodeproj/    # Xcode项目"
echo "    ├── XiuxianRPG/              # 源代码"
echo "    │   ├── *.swift              # Swift源文件"
echo "    │   ├── Assets.xcassets/     # 资源文件"
echo "    │   └── *.storyboard         # 界面文件"
echo "    ├── docs/                    # 文档"
echo "    ├── screenshots/             # 截图"
echo "    ├── videos/                  # 视频"
echo "    └── resources/               # 资源"

echo ""
echo "=========================================="
echo "项目检查完成！"
echo "=========================================="
echo ""
echo "下一步操作："
echo "1. 打开 XiuxianRPG.xcodeproj"
echo "2. 选择目标设备或模拟器"
echo "3. 点击运行按钮"
echo ""
echo "项目文档："
echo "- README.md          # 项目介绍"
echo "- docs/design.md     # 设计文档"
echo "- CHANGELOG.md       # 更新日志"
echo "- CONTRIBUTING.md    # 贡献指南"
echo "- STATS.md           # 项目统计"
echo "- SUMMARY.md         # 项目总结"
echo ""
echo "如需帮助，请查看文档或联系开发团队。"
echo "=========================================="