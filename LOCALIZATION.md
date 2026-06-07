# 国际化指南

## 国际化概述

### 国际化目标
- 支持多语言
- 支持多地区
- 支持多文化
- 支持无障碍访问

### 国际化原则
- **分离内容**：将文本与代码分离
- **使用标准**：使用国际化标准
- **本地化适配**：适配本地文化
- **测试验证**：全面测试验证

## 多语言支持

### 语言配置
1. **支持语言**
   - 简体中文（zh-Hans）
   - 繁体中文（zh-Hant）
   - 英语（en）
   - 日语（ja）
   - 韩语（ko）

2. **语言文件**
   ```
   XiuxianRPG/
   ├── Base.lproj/
   │   ├── Localizable.strings
   │   └── InfoPlist.strings
   ├── en.lproj/
   │   ├── Localizable.strings
   │   └── InfoPlist.strings
   ├── zh-Hans.lproj/
   │   ├── Localizable.strings
   │   └── InfoPlist.strings
   └── zh-Hant.lproj/
       ├── Localizable.strings
       └── InfoPlist.strings
   ```

3. **语言配置**
   ```swift
   // 语言配置
   class LanguageManager {
       static let shared = LanguageManager()
       
       func setLanguage(_ language: String) {
           UserDefaults.standard.set([language], forKey: "AppleLanguages")
           UserDefaults.standard.synchronize()
       }
       
       func getCurrentLanguage() -> String {
           return UserDefaults.standard.array(forKey: "AppleLanguages")?.first as? String ?? "en"
       }
   }
   ```

### 字符串本地化
1. **字符串文件**
   ```swift
   // en.lproj/Localizable.strings
   "game.title" = "Xiuxian RPG";
   "game.description" = "A pixel-style RPG game";
   "button.start" = "Start";
   "button.settings" = "Settings";
   "button.quit" = "Quit";
   
   // zh-Hans.lproj/Localizable.strings
   "game.title" = "修仙RPG";
   "game.description" = "像素风RPG游戏";
   "button.start" = "开始";
   "button.settings" = "设置";
   "button.quit" = "退出";
   ```

2. **字符串使用**
   ```swift
   // 使用本地化字符串
   class LocalizationManager {
       static func localizedString(for key: String) -> String {
           return NSLocalizedString(key, comment: "")
       }
   }
   
   // 使用示例
   let title = LocalizationManager.localizedString(for: "game.title")
   ```

3. **格式化字符串**
   ```swift
   // 格式化字符串
   "player.level" = "Level %d";
   "player.health" = "HP: %d/%d";
   "monster.name" = "Monster: %@";
   
   // 使用格式化字符串
   let levelText = String(format: NSLocalizedString("player.level", comment: ""), player.level)
   let healthText = String(format: NSLocalizedString("player.health", comment: ""), player.health, player.maxHealth)
   ```

### 数字格式化
1. **数字格式**
   ```swift
   // 数字格式化
   class NumberFormatter {
       static func formatNumber(_ number: Int) -> String {
           let formatter = NumberFormatter()
           formatter.numberStyle = .decimal
           return formatter.string(from: NSNumber(value: number)) ?? "\(number)"
       }
       
       static func formatCurrency(_ amount: Double) -> String {
           let formatter = NumberFormatter()
           formatter.numberStyle = .currency
           formatter.currencyCode = "CNY"
           return formatter.string(from: NSNumber(value: amount)) ?? "\(amount)"
       }
   }
   ```

2. **日期格式**
   ```swift
   // 日期格式化
   class DateFormatter {
       static func formatDate(_ date: Date) -> String {
           let formatter = Foundation.DateFormatter()
           formatter.dateStyle = .medium
           formatter.timeStyle = .short
           return formatter.string(from: date)
       }
   }
   ```

### 文本方向
1. **从左到右（LTR）**
   - 英语
   - 中文
   - 日语

2. **从右到左（RTL）**
   - 阿拉伯语
   - 希伯来语
   - 波斯语

3. **文本方向支持**
   ```swift
   // 文本方向支持
   class TextDirectionManager {
       static func isRTL() -> Bool {
           return UIApplication.shared.userInterfaceLayoutDirection == .rightToLeft
       }
       
       static func getTextAlignment() -> NSTextAlignment {
           return isRTL() ? .right : .left
       }
   }
   ```

## 地区适配

### 地区配置
1. **地区设置**
   ```swift
   // 地区设置
   class RegionManager {
       static let shared = RegionManager()
       
       func setRegion(_ region: String) {
           UserDefaults.standard.set(region, forKey: "AppleLocale")
           UserDefaults.standard.synchronize()
       }
       
       func getCurrentRegion() -> String {
           return UserDefaults.standard.string(forKey: "AppleLocale") ?? "zh_CN"
       }
   }
   ```

2. **地区适配**
   - 日期格式
   - 数字格式
   - 货币格式
   - 度量单位

### 文化适配
1. **颜色适配**
   ```swift
   // 颜色适配
   class ColorAdapter {
       static func adaptColor(for culture: String) -> UIColor {
           switch culture {
           case "zh":
               return UIColor.red // 中国红
           case "ja":
               return UIColor.white // 日本白
           case "ko":
               return UIColor.blue // 韩国蓝
           default:
               return UIColor.systemBlue
           }
       }
   }
   ```

2. **图标适配**
   ```swift
   // 图标适配
   class IconAdapter {
       static func adaptIcon(for culture: String) -> String {
           switch culture {
           case "zh":
               return "icon_cn"
           case "ja":
               return "icon_jp"
           case "ko":
               return "icon_kr"
           default:
               return "icon_default"
           }
       }
   }
   ```

3. **布局适配**
   ```swift
   // 布局适配
   class LayoutAdapter {
       static func adaptLayout(for culture: String) {
           switch culture {
           case "ar":
               // 阿拉伯语布局
               UIApplication.shared.userInterfaceLayoutDirection = .rightToLeft
           default:
               // 默认布局
               UIApplication.shared.userInterfaceLayoutDirection = .leftToRight
           }
       }
   }
   ```

## 无障碍访问

### 无障碍支持
1. **VoiceOver支持**
   ```swift
   // VoiceOver支持
   class AccessibilityManager {
       static func setupAccessibility() {
           // 设置无障碍标签
           button.accessibilityLabel = "Start Game"
           button.accessibilityHint = "Starts a new game"
           
           // 设置无障碍特性
           button.accessibilityTraits = .button
       }
   }
   ```

2. **动态字体**
   ```swift
   // 动态字体
   class DynamicFontManager {
       static func setupDynamicFont() {
           let font = UIFont.preferredFont(forTextStyle: .body)
           label.font = font
           
           // 监听字体大小变化
           NotificationCenter.default.addObserver(
               self,
               selector: #selector(updateFont),
               name: UIContentSizeCategory.didChangeNotification,
               object: nil
           )
       }
   }
   ```

3. **高对比度**
   ```swift
   // 高对比度
   class HighContrastManager {
       static func setupHighContrast() {
           if UIAccessibility.isDarkerSystemColorsEnabled {
               // 使用高对比度颜色
               label.textColor = UIColor.black
           }
       }
   }
   ```

### 无障碍测试
1. **VoiceOver测试**
   - 测试VoiceOver导航
   - 测试VoiceOver描述
   - 测试VoiceOver操作

2. **动态字体测试**
   - 测试不同字体大小
   - 测试字体缩放
   - 测试布局适应

3. **颜色测试**
   - 测试高对比度
   - 测试颜色盲
   - 测试颜色反转

## 国际化工具

### 本地化工具
1. **Xcode本地化**
   - 使用Xcode本地化工具
   - 导出本地化文件
   - 导入本地化文件

2. **第三方工具**
   - Lokalise
   - Crowdin
   - Transifex

3. **自动化工具**
   - 本地化脚本
   - 本地化验证
   - 本地化测试

### 本地化流程
1. **准备阶段**
   - 提取可本地化字符串
   - 创建本地化文件
   - 准备本地化资源

2. **翻译阶段**
   - 翻译字符串
   - 翻译资源
   - 翻译文档

3. **集成阶段**
   - 集成本地化文件
   - 测试本地化
   - 验证本地化

4. **维护阶段**
   - 更新本地化
   - 维护本地化
   - 优化本地化

## 国际化测试

### 测试类型
1. **功能测试**
   - 测试语言切换
   - 测试地区切换
   - 测试文化适配

2. **界面测试**
   - 测试文本显示
   - 测试布局适配
   - 测试字体显示

3. **兼容性测试**
   - 测试不同语言
   - 测试不同地区
   - 测试不同设备

### 测试用例
```swift
// 国际化测试
class LocalizationTests: XCTestCase {
    
    func testLanguageSwitch() {
        // 测试语言切换
        LanguageManager.shared.setLanguage("en")
        XCTAssertEqual(NSLocalizedString("game.title", comment: ""), "Xiuxian RPG")
        
        LanguageManager.shared.setLanguage("zh-Hans")
        XCTAssertEqual(NSLocalizedString("game.title", comment: ""), "修仙RPG")
    }
    
    func testRegionSettings() {
        // 测试地区设置
        RegionManager.shared.setRegion("zh_CN")
        XCTAssertEqual(RegionManager.shared.getCurrentRegion(), "zh_CN")
    }
    
    func testAccessibility() {
        // 测试无障碍访问
        let button = UIButton()
        button.accessibilityLabel = "Start Game"
        
        XCTAssertEqual(button.accessibilityLabel, "Start Game")
    }
}
```

## 国际化最佳实践

### 设计阶段
1. **分离内容**
   - 将文本与代码分离
   - 将资源与代码分离
   - 将配置与代码分离

2. **使用标准**
   - 使用国际化标准
   - 使用本地化标准
   - 使用无障碍标准

3. **考虑文化**
   - 考虑文化差异
   - 考虑文化敏感性
   - 考虑文化适配

### 开发阶段
1. **使用本地化**
   - 使用本地化字符串
   - 使用本地化资源
   - 使用本地化配置

2. **测试验证**
   - 测试多语言
   - 测试多地区
   - 测试多文化

3. **性能优化**
   - 优化本地化加载
   - 优化本地化缓存
   - 优化本地化内存

### 发布阶段
1. **本地化验证**
   - 验证本地化完整性
   - 验证本地化正确性
   - 验证本地化质量

2. **测试验证**
   - 测试本地化功能
   - 测试本地化兼容性
   - 测试本地化性能

3. **文档更新**
   - 更新本地化文档
   - 更新用户文档
   - 更新开发文档

## 国际化资源

### 本地化资源
1. **字符串资源**
   - 本地化字符串文件
   - 格式化字符串
   - 复数形式

2. **图像资源**
   - 本地化图像
   - 文化适配图像
   - 无障碍图像

3. **音频资源**
   - 本地化音频
   - 文化适配音效
   - 无障碍音频

### 国际化标准
1. **Unicode标准**
   - Unicode字符集
   - Unicode编码
   - Unicode标准化

2. **ISO标准**
   - ISO 639语言代码
   - ISO 3166国家代码
   - ISO 4217货币代码

3. **W3C标准**
   - 国际化标签
   - 语言标签
   - 文本方向

### 国际化社区
1. **开发者社区**
   - Apple开发者论坛
   - 国际化社区
   - 本地化社区

2. **翻译社区**
   - 翻译平台
   - 翻译工具
   - 翻译资源

3. **无障碍社区**
   - 无障碍组织
   - 无障碍标准
   - 无障碍工具

## 国际化示例

### 完整示例
```swift
// 国际化管理器
class InternationalizationManager {
    static let shared = InternationalizationManager()
    
    func setupInternationalization() {
        // 设置语言
        setupLanguage()
        
        // 设置地区
        setupRegion()
        
        // 设置无障碍
        setupAccessibility()
    }
    
    private func setupLanguage() {
        let language = LanguageManager.shared.getCurrentLanguage()
        // 设置语言
    }
    
    private func setupRegion() {
        let region = RegionManager.shared.getCurrentRegion()
        // 设置地区
    }
    
    private func setupAccessibility() {
        // 设置无障碍
    }
    
    func localizedString(for key: String) -> String {
        return NSLocalizedString(key, comment: "")
    }
    
    func formatNumber(_ number: Int) -> String {
        return NumberFormatter.formatNumber(number)
    }
    
    func formatDate(_ date: Date) -> String {
        return DateFormatter.formatDate(date)
    }
}
```

### 使用示例
```swift
// 使用国际化
class GameViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // 设置界面
        setupUI()
        
        // 设置本地化
        setupLocalization()
    }
    
    private func setupUI() {
        // 设置标题
        title = InternationalizationManager.shared.localizedString(for: "game.title")
        
        // 设置按钮
        let startButton = UIButton()
        startButton.setTitle(InternationalizationManager.shared.localizedString(for: "button.start"), for: .normal)
        
        // 设置标签
        let levelLabel = UILabel()
        levelLabel.text = String(format: InternationalizationManager.shared.localizedString(for: "player.level"), player.level)
    }
    
    private func setupLocalization() {
        // 设置无障碍
        startButton.accessibilityLabel = InternationalizationManager.shared.localizedString(for: "button.start")
        startButton.accessibilityHint = InternationalizationManager.shared.localizedString(for: "button.start.hint")
    }
}
```

---

**最后更新**：2026年6月7日  
**国际化版本**：1.0.0  
**国际化状态**：已规划