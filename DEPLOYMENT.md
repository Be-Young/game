# 部署指南

## 部署环境

### 开发环境
- **操作系统**：macOS 13.0+
- **开发工具**：Xcode 15.0+
- **编程语言**：Swift 5.0+
- **游戏框架**：SpriteKit
- **版本控制**：Git

### 测试环境
- **模拟器**：iOS Simulator
- **真机**：iOS 16.0+ 设备
- **测试框架**：XCTest
- **性能工具**：Instruments

### 生产环境
- **目标平台**：iOS 16.0+
- **设备支持**：iPhone, iPad, iPod touch
- **App Store**：Apple App Store
- **证书**：Apple Developer Program

## 部署流程

### 开发环境部署
1. **环境准备**
   ```bash
   # 安装Xcode
   # 从App Store安装Xcode
   
   # 安装命令行工具
   xcode-select --install
   
   # 验证安装
   xcodebuild -version
   ```

2. **项目克隆**
   ```bash
   # 克隆项目
   git clone https://github.com/your-username/xiuxian-rpg.git
   cd xiuxian-rpg
   
   # 打开项目
   open XiuxianRPG.xcodeproj
   ```

3. **依赖安装**
   ```bash
   # 如果使用CocoaPods
   pod install
   
   # 如果使用Swift Package Manager
   # Xcode会自动解析依赖
   ```

4. **运行项目**
   - 选择目标设备或模拟器
   - 点击运行按钮
   - 等待编译完成
   - 开始调试

### 测试环境部署
1. **单元测试**
   ```bash
   # 运行单元测试
   xcodebuild test \
     -project XiuxianRPG.xcodeproj \
     -scheme XiuxianRPG \
     -destination 'platform=iOS Simulator,name=iPhone 14,OS=16.0'
   ```

2. **UI测试**
   ```bash
   # 运行UI测试
   xcodebuild test \
     -project XiuxianRPG.xcodeproj \
     -scheme XiuxianRPG \
     -destination 'platform=iOS Simulator,name=iPhone 14,OS=16.0' \
     -only-testing:XiuxianRPGUITests
   ```

3. **性能测试**
   ```bash
   # 使用Instruments进行性能测试
   instruments -t "Time Profiler" \
     -D trace.trace \
     /path/to/XiuxianRPG.app
   ```

### 生产环境部署
1. **证书配置**
   ```bash
   # 登录Apple Developer
   # 创建App ID
   # 创建Development Certificate
   # 创建Distribution Certificate
   # 创建Provisioning Profile
   ```

2. **应用配置**
   ```bash
   # 配置Bundle Identifier
   # 配置Version和Build号
   # 配置App Icons
   # 配置Launch Screen
   ```

3. **归档打包**
   ```bash
   # 归档项目
   xcodebuild archive \
     -project XiuxianRPG.xcodeproj \
     -scheme XiuxianRPG \
     -archivePath XiuxianRPG.xcarchive
   
   # 导出IPA
   xcodebuild -exportArchive \
     -archivePath XiuxianRPG.xcarchive \
     -exportPath output \
     -exportOptionsPlist ExportOptions.plist
   ```

4. **上传App Store**
   ```bash
   # 使用Application Loader上传
   # 或使用xcrun上传
   xcrun altool --upload-app \
     -f output/XiuxianRPG.ipa \
     -t ios \
     -u your-apple-id@example.com \
     -p your-app-specific-password
   ```

## 配置文件

### ExportOptions.plist
```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>method</key>
    <string>app-store</string>
    <key>teamID</key>
    <string>YOUR_TEAM_ID</string>
    <key>uploadBitcode</key>
    <true/>
    <key>uploadSymbols</key>
    <true/>
</dict>
</plist>
```

### Info.plist配置
```xml
<key>CFBundleDisplayName</key>
<string>修仙RPG</string>
<key>CFBundleIdentifier</key>
<string>com.yourcompany.xiuxianrpg</string>
<key>CFBundleVersion</key>
<string>1</string>
<key>CFBundleShortVersionString</key>
<string>1.0.0</string>
<key>LSRequiresIPhoneOS</key>
<true/>
<key>UILaunchStoryboardName</key>
<string>LaunchScreen</string>
<key>UIMainStoryboardFile</key>
<string>Main</string>
<key>UIRequiredDeviceCapabilities</key>
<array>
    <string>armv7</string>
</array>
<key>UISupportedInterfaceOrientations</key>
<array>
    <string>UIInterfaceOrientationPortrait</string>
    <string>UIInterfaceOrientationLandscapeLeft</string>
    <string>UIInterfaceOrientationLandscapeRight</string>
</array>
```

## 环境变量

### 开发环境变量
```bash
# 开发环境配置
export DEVELOPMENT_TEAM=YOUR_TEAM_ID
export CODE_SIGN_IDENTITY=Apple Development
export PROVISIONING_PROFILE_SPECIFIER=XiuxianRPG_Dev
```

### 生产环境变量
```bash
# 生产环境配置
export DEVELOPMENT_TEAM=YOUR_TEAM_ID
export CODE_SIGN_IDENTITY=iPhone Distribution
export PROVISIONING_PROFILE_SPECIFIER=XiuxianRPG_Distribution
```

## 自动化部署

### Fastlane配置
```ruby
# Fastfile
default_platform(:ios)

platform :ios do
  desc "Run tests"
  lane :test do
    scan(scheme: "XiuxianRPG")
  end
  
  desc "Build and upload to App Store"
  lane :release do
    increment_build_number
    build_app(scheme: "XiuxianRPG")
    upload_to_app_store
  end
end
```

### GitHub Actions配置
```yaml
# .github/workflows/ios.yml
name: iOS CI

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  build:
    runs-on: macos-latest
    
    steps:
    - uses: actions/checkout@v2
    
    - name: Select Xcode
      run: sudo xcode-select -s /Applications/Xcode_15.0.app
      
    - name: Build
      run: |
        xcodebuild clean build \
          -project XiuxianRPG.xcodeproj \
          -scheme XiuxianRPG \
          -sdk iphonesimulator \
          -destination 'platform=iOS Simulator,name=iPhone 14,OS=16.0'
          
    - name: Test
      run: |
        xcodebuild test \
          -project XiuxianRPG.xcodeproj \
          -scheme XiuxianRPG \
          -sdk iphonesimulator \
          -destination 'platform=iOS Simulator,name=iPhone 14,OS=16.0'
```

## 部署检查清单

### 部署前检查
- [ ] 代码已提交并推送
- [ ] 所有测试通过
- [ ] 版本号已更新
- [ ] 配置文件已更新
- [ ] 资源文件已优化
- [ ] 文档已更新

### 部署中检查
- [ ] 证书有效
- [ ] 配置正确
- [ ] 构建成功
- [ ] 测试通过
- [ ] 签名正确
- [ ] 包大小合理

### 部署后检查
- [ ] 应用可安装
- [ ] 应用可启动
- [ ] 功能正常
- [ ] 性能良好
- [ ] 无崩溃
- [ ] 用户反馈

## 故障排除

### 常见问题
1. **证书问题**
   - 检查证书是否过期
   - 检查证书是否匹配
   - 检查Provisioning Profile
   - 重新生成证书

2. **签名问题**
   - 检查Code Signing Identity
   - 检查Development Team
   - 检查Bundle Identifier
   - 清理DerivedData

3. **构建问题**
   - 检查Xcode版本
   - 检查SDK版本
   - 检查依赖库
   - 清理构建缓存

4. **上传问题**
   - 检查Apple ID
   - 检查App专用密码
   - 检查应用大小
   - 检查元数据

### 调试技巧
1. **查看日志**
   ```bash
   # 查看设备日志
   xcrun simctl spawn booted log stream
   
   # 查看崩溃日志
   xcrun simctl spawn booted log collect
   ```

2. **性能分析**
   ```bash
   # 使用Instruments
   instruments -t "Time Profiler" /path/to/app
   
   # 使用Xcode调试器
   # 设置断点，查看变量
   ```

3. **内存分析**
   ```bash
   # 使用Memory Graph
   # 在Xcode中查看内存引用
   
   # 使用Leaks工具
   # 检测内存泄漏
   ```

## 回滚策略

### 回滚条件
- 严重bug影响核心功能
- 性能问题严重影响体验
- 安全漏洞需要立即修复
- 数据丢失或损坏

### 回滚步骤
1. **通知用户**
   - 发布公告
   - 说明问题情况
   - 提供临时解决方案

2. **回滚版本**
   - 回滚到上个稳定版本
   - 更新App Store
   - 通知用户更新

3. **修复问题**
   - 分析问题原因
   - 修复问题
   - 测试验证
   - 重新发布

### 回滚后
1. **问题分析**
   - 分析问题原因
   - 总结经验教训
   - 改进开发流程

2. **预防措施**
   - 加强测试覆盖
   - 改进代码审查
   - 完善监控报警

## 监控和报警

### 监控指标
1. **性能指标**
   - 响应时间
   - 吞吐量
   - 错误率
   - 资源使用

2. **业务指标**
   - 用户数量
   - 活跃用户
   - 留存率
   - 收入指标

3. **技术指标**
   - 崩溃率
   - ANR率
   - 网络成功率
   - 加载时间

### 报警配置
1. **报警阈值**
   - 崩溃率 > 1%
   - 错误率 > 5%
   - 响应时间 > 3秒
   - CPU使用 > 80%

2. **报警方式**
   - 邮件报警
   - 短信报警
   - 电话报警
   - 即时通讯报警

3. **报警处理**
   - 接收报警
   - 分析问题
   - 处理问题
   - 反馈结果

## 安全考虑

### 应用安全
1. **代码混淆**
   - 使用Swift编译器优化
   - 使用代码混淆工具
   - 移除调试符号

2. **数据加密**
   - 使用HTTPS通信
   - 加密敏感数据
   - 安全存储密钥

3. **权限控制**
   - 最小权限原则
   - 权限使用说明
   - 权限撤销处理

### 通信安全
1. **网络安全**
   - 使用HTTPS
   - 证书固定
   - 防中间人攻击

2. **数据安全**
   - 数据加密传输
   - 数据加密存储
   - 数据完整性校验

3. **身份验证**
   - 使用OAuth2.0
   - 使用JWT令牌
   - 多因素认证

## 性能优化

### 启动优化
1. **减少启动时间**
   - 延迟加载
   - 异步初始化
   - 减少启动任务

2. **优化启动流程**
   - 优化AppDelegate
   - 优化首屏加载
   - 优化数据加载

### 运行时优化
1. **内存优化**
   - 使用对象池
   - 避免内存泄漏
   - 优化图片使用

2. **CPU优化**
   - 优化算法复杂度
   - 使用多线程
   - 避免主线程阻塞

3. **网络优化**
   - 减少网络请求
   - 使用缓存
   - 压缩数据

### 渲染优化
1. **图形优化**
   - 使用纹理图集
   - 减少绘制调用
   - 优化动画性能

2. **UI优化**
   - 减少视图层级
   - 优化布局计算
   - 使用懒加载

---

**最后更新**：2026年6月7日  
**部署环境**：iOS 16.0+  
**部署状态**：正常