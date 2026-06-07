# 测试指南

## 测试概述

### 测试目标
- 确保功能正确性
- 验证性能表现
- 保证用户体验
- 预防潜在问题

### 测试原则
- **全面性**：覆盖所有功能模块
- **可重复性**：测试结果可重复
- **独立性**：测试用例相互独立
- **自动化**：尽可能自动化测试

### 测试类型
1. **单元测试**：测试单个函数或类
2. **集成测试**：测试模块间集成
3. **UI测试**：测试用户界面
4. **性能测试**：测试性能表现
5. **安全测试**：测试安全性
6. **兼容性测试**：测试兼容性

## 单元测试

### 测试框架
使用XCTest框架进行单元测试：

```swift
import XCTest
@testable import XiuxianRPG

class GameManagerTests: XCTestCase {
    
    var gameManager: GameManager!
    
    override func setUp() {
        super.setUp()
        gameManager = GameManager.shared
    }
    
    override func tearDown() {
        gameManager = nil
        super.tearDown()
    }
    
    func testPlayerInitialization() {
        let player = gameManager.getPlayer()
        XCTAssertEqual(player.health, 100)
        XCTAssertEqual(player.attack, 10)
        XCTAssertEqual(player.defense, 5)
    }
    
    func testLevelUp() {
        let player = gameManager.getPlayer()
        player.cultivation = 100
        gameManager.levelUp()
        XCTAssertEqual(player.level, 2)
    }
}
```

### 测试用例设计
1. **正常流程测试**
   - 测试预期输入
   - 验证预期输出
   - 检查状态变化

2. **边界条件测试**
   - 测试最小值
   - 测试最大值
   - 测试边界值

3. **异常情况测试**
   - 测试无效输入
   - 测试异常处理
   - 测试错误恢复

### 测试覆盖
目标测试覆盖率：80%以上

```swift
// 测试覆盖示例
class PlayerTests: XCTestCase {
    
    func testHealthCalculation() {
        // 测试生命值计算
        let player = Player()
        player.maxHealth = 100
        player.health = 50
        
        let healthPercentage = player.healthPercentage
        XCTAssertEqual(healthPercentage, 0.5)
    }
    
    func testDamageCalculation() {
        // 测试伤害计算
        let player = Player()
        player.attack = 10
        
        let damage = player.calculateDamage(defense: 5)
        XCTAssertEqual(damage, 5)
    }
    
    func testLevelUpRequirements() {
        // 测试升级需求
        let player = Player()
        player.level = 1
        player.cultivation = 100
        
        let canLevelUp = player.canLevelUp()
        XCTAssertTrue(canLevelUp)
    }
}
```

## 集成测试

### 测试范围
1. **模块集成测试**
   - 测试GameManager与QuestManager
   - 测试GameManager与AchievementManager
   - 测试GameManager与SkillManager

2. **系统集成测试**
   - 测试游戏流程
   - 测试数据流
   - 测试事件处理

3. **第三方集成测试**
   - 测试SpriteKit集成
   - 测试UIKit集成
   - 测试系统框架集成

### 测试示例
```swift
class IntegrationTests: XCTestCase {
    
    func testQuestCompletion() {
        // 测试任务完成流程
        let questManager = QuestManager.shared
        let gameManager = GameManager.shared
        
        // 接受任务
        let quest = questManager.getAvailableQuests().first!
        questManager.acceptQuest(quest)
        
        // 完成任务条件
        gameManager.defeatMonster()
        
        // 检查任务完成
        XCTAssertTrue(questManager.isQuestCompleted(quest))
    }
    
    func testAchievementUnlock() {
        // 测试成就解锁流程
        let achievementManager = AchievementManager.shared
        let gameManager = GameManager.shared
        
        // 达成成就条件
        for _ in 0..<100 {
            gameManager.defeatMonster()
        }
        
        // 检查成就解锁
        let achievement = achievementManager.getAchievement(id: "kill_100")
        XCTAssertTrue(achievement.isUnlocked)
    }
}
```

## UI测试

### 测试框架
使用XCUITest框架进行UI测试：

```swift
import XCTest

class GameUITests: XCTestCase {
    
    let app = XCUIApplication()
    
    override func setUp() {
        super.setUp()
        continueAfterFailure = false
        app.launch()
    }
    
    func testBattleButton() {
        // 测试战斗按钮
        let battleButton = app.buttons["battleButton"]
        XCTAssertTrue(battleButton.exists)
        
        battleButton.tap()
        
        // 验证战斗开始
        let monsterLabel = app.staticTexts["monsterLabel"]
        XCTAssertTrue(monsterLabel.exists)
    }
    
    func testNavigation() {
        // 测试导航
        let nextAreaButton = app.buttons["nextAreaButton"]
        XCTAssertTrue(nextAreaButton.exists)
        
        nextAreaButton.tap()
        
        // 验证区域切换
        let areaLabel = app.staticTexts["areaLabel"]
        XCTAssertTrue(areaLabel.exists)
    }
}
```

### 测试场景
1. **主界面测试**
   - 测试按钮点击
   - 测试界面显示
   - 测试导航流程

2. **战斗界面测试**
   - 测试战斗开始
   - 测试技能释放
   - 测试战斗结束

3. **背包界面测试**
   - 测试物品显示
   - 测试装备操作
   - 测试物品使用

## 性能测试

### 测试指标
1. **帧率测试**
   - 目标帧率：60 FPS
   - 最低帧率：30 FPS
   - 测试场景：战斗、探索、UI操作

2. **内存测试**
   - 目标内存：<200MB
   - 内存泄漏检测
   - 内存使用监控

3. **CPU测试**
   - 目标CPU：<30%
   - CPU使用监控
   - 热点分析

4. **启动时间测试**
   - 目标时间：<3秒
   - 冷启动测试
   - 热启动测试

### 测试工具
1. **Instruments**
   - Time Profiler：CPU分析
   - Allocations：内存分配
   - Leaks：内存泄漏
   - Core Animation：渲染性能

2. **Xcode调试工具**
   - Memory Graph：内存引用
   - View Hierarchy：视图层级
   - Network：网络请求

3. **自定义监控**
   - FPS监控
   - 内存监控
   - CPU监控

### 测试示例
```swift
class PerformanceTests: XCTestCase {
    
    func testBattlePerformance() {
        // 测试战斗性能
        let gameManager = GameManager.shared
        
        measure {
            for _ in 0..<100 {
                gameManager.spawnMonster()
                while !gameManager.isMonsterDefeated() {
                    _ = gameManager.playerAttack()
                    if !gameManager.isMonsterDefeated() {
                        _ = gameManager.monsterAttack()
                    }
                }
                gameManager.defeatMonster()
            }
        }
    }
    
    func testCultivationPerformance() {
        // 测试修炼性能
        let gameManager = GameManager.shared
        
        measure {
            for _ in 0..<1000 {
                gameManager.cultivate()
            }
        }
    }
    
    func testMemoryUsage() {
        // 测试内存使用
        let gameManager = GameManager.shared
        
        // 记录初始内存
        let initialMemory = getMemoryUsage()
        
        // 执行操作
        for _ in 0..<100 {
            gameManager.spawnMonster()
            gameManager.defeatMonster()
        }
        
        // 记录最终内存
        let finalMemory = getMemoryUsage()
        
        // 验证内存增长
        let memoryIncrease = finalMemory - initialMemory
        XCTAssertLessThan(memoryIncrease, 10 * 1024 * 1024) // 10MB
    }
    
    private func getMemoryUsage() -> UInt64 {
        var info = mach_task_basic_info()
        var count = mach_msg_type_number_t(MemoryLayout<mach_task_basic_info>.size) / 4
        
        let result: kern_return_t = withUnsafeMutablePointer(to: &info) {
            $0.withMemoryRebound(to: integer_t.self, capacity: 1) {
                task_info(mach_task_self_, task_flavor_t(MACH_TASK_BASIC_INFO), $0, &count)
            }
        }
        
        return result == KERN_SUCCESS ? info.resident_size : 0
    }
}
```

## 安全测试

### 测试内容
1. **数据安全测试**
   - 测试数据加密
   - 测试数据存储
   - 测试数据传输

2. **权限测试**
   - 测试权限请求
   - 测试权限使用
   - 测试权限撤销

3. **输入验证测试**
   - 测试边界输入
   - 测试特殊字符
   - 测试注入攻击

### 测试示例
```swift
class SecurityTests: XCTestCase {
    
    func testDataEncryption() {
        // 测试数据加密
        let saveManager = SaveManager.shared
        
        // 保存数据
        saveManager.saveGame()
        
        // 验证数据加密
        let saveData = saveManager.getSaveData()
        XCTAssertNotNil(saveData)
        
        // 验证数据完整性
        let loadedData = saveManager.loadGame()
        XCTAssertTrue(loadedData)
    }
    
    func testInputValidation() {
        // 测试输入验证
        let gameManager = GameManager.shared
        
        // 测试无效输入
        let player = gameManager.getPlayer()
        player.health = -100
        
        // 验证输入验证
        XCTAssertGreaterThanOrEqual(player.health, 0)
    }
}
```

## 兼容性测试

### 测试范围
1. **设备兼容性**
   - iPhone设备
   - iPad设备
   - iPod touch设备

2. **系统版本兼容性**
   - iOS 16.0
   - iOS 16.1
   - iOS 16.2
   - iOS 16.3
   - iOS 16.4
   - iOS 16.5
   - iOS 16.6

3. **屏幕尺寸兼容性**
   - iPhone SE
   - iPhone 14
   - iPhone 14 Pro
   - iPhone 14 Pro Max
   - iPad mini
   - iPad Air
   - iPad Pro

### 测试工具
1. **Xcode Simulator**
   - 模拟不同设备
   - 模拟不同系统版本
   - 模拟不同屏幕尺寸

2. **真机测试**
   - 实际设备测试
   - 真实环境测试
   - 性能测试

### 测试示例
```swift
class CompatibilityTests: XCTestCase {
    
    func testDeviceCompatibility() {
        // 测试设备兼容性
        let device = UIDevice.current
        let model = device.model
        let systemVersion = device.systemVersion
        
        print("Device: \(model)")
        print("iOS Version: \(systemVersion)")
        
        // 验证设备支持
        XCTAssertTrue(supportedDevices.contains(model))
    }
    
    func testScreenSizeCompatibility() {
        // 测试屏幕尺寸兼容性
        let screen = UIScreen.main
        let bounds = screen.bounds
        let scale = screen.scale
        
        print("Screen Size: \(bounds.size)")
        print("Screen Scale: \(scale)")
        
        // 验证屏幕尺寸支持
        XCTAssertTrue(supportedScreenSizes.contains(bounds.size))
    }
}
```

## 测试环境

### 开发环境
- **操作系统**：macOS 13.0+
- **开发工具**：Xcode 15.0+
- **模拟器**：iOS Simulator
- **测试设备**：iOS 16.0+ 设备

### 测试配置
```swift
// 测试配置
class TestConfiguration {
    
    // 测试超时时间
    static let timeout: TimeInterval = 30.0
    
    // 测试重试次数
    static let retryCount = 3
    
    // 测试数据目录
    static let testDataDirectory = "TestData"
    
    // 测试报告目录
    static let testReportDirectory = "TestReports"
}
```

## 测试流程

### 测试计划
1. **需求分析**
   - 分析测试需求
   - 确定测试范围
   - 制定测试计划

2. **测试设计**
   - 设计测试用例
   - 准备测试数据
   - 配置测试环境

3. **测试执行**
   - 执行测试用例
   - 记录测试结果
   - 报告测试问题

4. **测试评估**
   - 分析测试结果
   - 评估测试质量
   - 提出改进建议

### 测试执行
1. **手动测试**
   - 执行测试用例
   - 记录测试结果
   - 报告测试问题

2. **自动化测试**
   - 运行自动化脚本
   - 收集测试结果
   - 生成测试报告

3. **持续集成**
   - 自动运行测试
   - 自动报告结果
   - 自动通知问题

## 测试报告

### 报告内容
1. **测试概述**
   - 测试目标
   - 测试范围
   - 测试时间

2. **测试结果**
   - 测试用例数
   - 通过用例数
   - 失败用例数
   - 测试覆盖率

3. **问题报告**
   - 问题描述
   - 重现步骤
   - 期望结果
   - 实际结果

4. **改进建议**
   - 功能改进建议
   - 性能改进建议
   - 用户体验建议

### 报告示例
```markdown
# 测试报告

## 测试概述
- **测试时间**：2026年6月7日
- **测试版本**：1.0.0
- **测试环境**：iOS 16.0, iPhone 14

## 测试结果
- **总测试用例**：150
- **通过用例**：145
- **失败用例**：5
- **测试覆盖率**：85%

## 问题报告
1. **问题1**
   - **描述**：战斗界面显示异常
   - **重现步骤**：进入战斗，点击技能按钮
   - **期望结果**：技能正常释放
   - **实际结果**：界面卡顿

2. **问题2**
   - **描述**：存档加载失败
   - **重现步骤**：退出游戏，重新进入
   - **期望结果**：存档正常加载
   - **实际结果**：存档丢失

## 改进建议
1. **功能改进**
   - 添加更多技能效果
   - 优化战斗动画

2. **性能改进**
   - 优化内存使用
   - 提高渲染性能

3. **用户体验**
   - 优化界面布局
   - 添加操作提示
```

## 测试自动化

### 自动化框架
1. **XCTest**
   - 单元测试框架
   - UI测试框架
   - 性能测试框架

2. **第三方框架**
   - Quick：BDD测试框架
   - Nimble：断言框架
   - OHHTTPStubs：网络模拟

### 自动化脚本
```swift
// 自动化测试脚本
class AutomatedTests {
    
    func runAllTests() {
        // 运行单元测试
        runUnitTests()
        
        // 运行集成测试
        runIntegrationTests()
        
        // 运行UI测试
        runUITests()
        
        // 运行性能测试
        runPerformanceTests()
        
        // 生成测试报告
        generateTestReport()
    }
    
    private func runUnitTests() {
        // 运行单元测试
        let testSuite = XCTestSuite(forTestCaseClass: GameManagerTests.self)
        testSuite.run()
    }
    
    private func runIntegrationTests() {
        // 运行集成测试
        let testSuite = XCTestSuite(forTestCaseClass: IntegrationTests.self)
        testSuite.run()
    }
    
    private func runUITests() {
        // 运行UI测试
        let testSuite = XCTestSuite(forTestCaseClass: GameUITests.self)
        testSuite.run()
    }
    
    private func runPerformanceTests() {
        // 运行性能测试
        let testSuite = XCTestSuite(forTestCaseClass: PerformanceTests.self)
        testSuite.run()
    }
    
    private func generateTestReport() {
        // 生成测试报告
        let report = TestReport()
        report.generate()
    }
}
```

## 测试最佳实践

### 测试设计
1. **测试命名**
   - 使用描述性名称
   - 遵循命名规范
   - 包含测试意图

2. **测试结构**
   - 遵循AAA模式
   - Arrange：准备测试数据
   - Act：执行测试操作
   - Assert：验证测试结果

3. **测试数据**
   - 使用有意义的数据
   - 避免硬编码
   - 使用测试夹具

### 测试执行
1. **测试顺序**
   - 先执行快速测试
   - 后执行慢速测试
   - 并行执行独立测试

2. **测试隔离**
   - 测试用例独立
   - 避免测试依赖
   - 清理测试数据

3. **测试监控**
   - 监控测试执行
   - 记录测试结果
   - 分析测试失败

### 测试维护
1. **测试更新**
   - 定期更新测试
   - 适应代码变更
   - 删除过时测试

2. **测试重构**
   - 重构测试代码
   - 提高测试质量
   - 减少测试重复

3. **测试文档**
   - 编写测试文档
   - 记录测试经验
   - 分享测试知识

---

**最后更新**：2026年6月7日  
**测试版本**：1.0.0  
**测试状态**：已完成