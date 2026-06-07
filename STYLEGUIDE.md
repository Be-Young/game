# 代码规范指南

## 代码规范概述

### 规范目标
- 提高代码可读性
- 保持代码一致性
- 减少代码错误
- 提高开发效率

### 规范原则
- **简洁性**：代码简洁明了
- **一致性**：保持风格一致
- **可读性**：易于理解
- **可维护性**：易于维护

## Swift代码规范

### 命名规范
1. **变量命名**
   ```swift
   // 好的命名
   let playerHealth = 100
   let monsterAttack = 10
   let currentLevel = 1
   
   // 不好的命名
   let ph = 100
   let ma = 10
   let cl = 1
   ```

2. **函数命名**
   ```swift
   // 好的命名
   func calculateDamage() -> Int
   func updatePlayerHealth()
   func checkCollision() -> Bool
   
   // 不好的命名
   func calc() -> Int
   func update()
   func check() -> Bool
   ```

3. **类命名**
   ```swift
   // 好的命名
   class GameManager
   class PlayerController
   class MonsterAI
   
   // 不好的命名
   class GM
   class PC
   class MA
   ```

4. **常量命名**
   ```swift
   // 好的命名
   let maximumHealth = 100
   let defaultAttack = 10
   let baseDefense = 5
   
   // 不好的命名
   let MAX_HP = 100
   let ATK = 10
   let DEF = 5
   ```

### 代码格式
1. **缩进**
   ```swift
   // 使用4个空格缩进
   class GameManager {
       func update() {
           if condition {
               // 代码
           }
       }
   }
   ```

2. **空格**
   ```swift
   // 好的格式
   let x = 1 + 2
   func calculate(a: Int, b: Int) -> Int
   if condition && otherCondition
   
   // 不好的格式
   let x=1+2
   func calculate(a:Int,b:Int)->Int
   if condition&&otherCondition
   ```

3. **空行**
   ```swift
   // 使用空行分隔逻辑块
   class GameManager {
       var player: Player
       var monster: Monster
       
       func update() {
           updatePlayer()
           updateMonster()
       }
       
       func updatePlayer() {
           // 更新玩家
       }
       
       func updateMonster() {
           // 更新怪物
       }
   }
   ```

### 代码结构
1. **类结构**
   ```swift
   // 类结构顺序
   class GameManager {
       // MARK: - 属性
       var player: Player
       var monster: Monster
       
       // MARK: - 初始化
       init() {
           // 初始化
       }
       
       // MARK: - 公开方法
       func update() {
           // 更新
       }
       
       // MARK: - 私有方法
       private func updatePlayer() {
           // 更新玩家
       }
   }
   ```

2. **MARK注释**
   ```swift
   // 使用MARK注释分隔代码块
   class GameManager {
       // MARK: - 属性
       
       // MARK: - 初始化
       
       // MARK: - 公开方法
       
       // MARK: - 私有方法
       
       // MARK: - 代理方法
   }
   ```

3. **访问控制**
   ```swift
   // 使用适当的访问控制
   class GameManager {
       public var player: Player
       private var monster: Monster
       internal var currentArea: Area
       
       public func update() {
           // 公开方法
       }
       
       private func updatePlayer() {
           // 私有方法
       }
   }
   ```

### 注释规范
1. **文档注释**
   ```swift
   /// 计算伤害值
   /// - Parameters:
   ///   - attack: 攻击力
   ///   - defense: 防御力
   /// - Returns: 伤害值
   func calculateDamage(attack: Int, defense: Int) -> Int {
       return attack - defense
   }
   ```

2. **行内注释**
   ```swift
   // 计算伤害值
   let damage = attack - defense
   
   // 检查是否死亡
   if health <= 0 {
       // 处理死亡
   }
   ```

3. **MARK注释**
   ```swift
   // MARK: - 属性
   var player: Player
   
   // MARK: - 初始化
   init() {
       // 初始化
   }
   ```

### 错误处理
1. **错误处理**
   ```swift
   // 使用do-catch处理错误
   do {
       try performOperation()
   } catch {
       print("Error: \(error)")
   }
   ```

2. **可选值处理**
   ```swift
   // 使用可选绑定
   if let player = getPlayer() {
       // 使用player
   }
   
   // 使用guard语句
   guard let player = getPlayer() else {
       return
   }
   
   // 使用nil合并运算符
   let player = getPlayer() ?? defaultPlayer
   ```

3. **断言**
   ```swift
   // 使用断言检查条件
   assert(health >= 0, "Health should be non-negative")
   assert(level > 0, "Level should be positive")
   ```

## 代码组织

### 文件组织
1. **文件结构**
   ```
   XiuxianRPG/
   ├── Models/
   │   ├── Player.swift
   │   ├── Monster.swift
   │   └── Equipment.swift
   ├── Controllers/
   │   ├── GameManager.swift
   │   ├── QuestManager.swift
   │   └── AchievementManager.swift
   ├── Views/
   │   ├── GameScene.swift
   │   ├── UIManager.swift
   │   └── PixelArtGenerator.swift
   └── Utilities/
       ├── Extensions.swift
       ├── Constants.swift
       └── Helpers.swift
   ```

2. **导入语句**
   ```swift
   // 导入语句顺序
   import Foundation
   import UIKit
   import SpriteKit
   import AVFoundation
   ```

3. **类定义**
   ```swift
   // 类定义顺序
   class GameManager {
       // 1. 类型别名
       
       // 2. 常量
       
       // 3. 变量
       
       // 4. 初始化器
       
       // 5. 公开方法
       
       // 6. 私有方法
       
       // 7. 代理方法
   }
   ```

### 代码组织
1. **方法组织**
   ```swift
   // 方法组织顺序
   class GameManager {
       // MARK: - 生命周期方法
       init() {}
       deinit {}
       
       // MARK: - 公开方法
       func update() {}
       func render() {}
       
       // MARK: - 私有方法
       private func updatePlayer() {}
       private func updateMonster() {}
       
       // MARK: - 辅助方法
       private func calculateDamage() -> Int { return 0 }
   }
   ```

2. **属性组织**
   ```swift
   // 属性组织顺序
   class GameManager {
       // MARK: - 计算属性
       var healthPercentage: CGFloat {
           return CGFloat(health) / CGFloat(maxHealth)
       }
       
       // MARK: - 存储属性
       var player: Player
       var monster: Monster
       
       // MARK: - 常量
       let maximumLevel = 100
   }
   ```

## 代码质量

### 代码复杂度
1. **圈复杂度**
   - 保持方法圈复杂度<10
   - 避免深度嵌套
   - 使用早期返回

2. **方法长度**
   - 保持方法<20行
   - 提取重复代码
   - 使用辅助方法

3. **类长度**
   - 保持类<200行
   - 分离职责
   - 使用协议

### 代码重复
1. **DRY原则**
   ```swift
   // 好的代码
   func calculateDamage(attack: Int, defense: Int) -> Int {
       return max(0, attack - defense)
   }
   
   let playerDamage = calculateDamage(attack: playerAttack, defense: monsterDefense)
   let monsterDamage = calculateDamage(attack: monsterAttack, defense: playerDefense)
   
   // 不好的代码
   let playerDamage = max(0, playerAttack - monsterDefense)
   let monsterDamage = max(0, monsterAttack - playerDefense)
   ```

2. **提取方法**
   ```swift
   // 提取重复代码
   func updatePlayer() {
       updateHealth()
       updateAttack()
       updateDefense()
   }
   
   private func updateHealth() {
       // 更新生命值
   }
   
   private func updateAttack() {
       // 更新攻击力
   }
   ```

### 代码测试
1. **可测试性**
   ```swift
   // 易于测试的代码
   class GameManager {
       func calculateDamage(attack: Int, defense: Int) -> Int {
           return max(0, attack - defense)
       }
   }
   
   // 测试
   func testCalculateDamage() {
       let damage = gameManager.calculateDamage(attack: 10, defense: 5)
       XCTAssertEqual(damage, 5)
   }
   ```

2. **依赖注入**
   ```swift
   // 使用依赖注入
   class GameManager {
       let networkService: NetworkService
       
       init(networkService: NetworkService) {
           self.networkService = networkService
       }
   }
   ```

## 代码审查

### 审查清单
1. **命名规范**
   - [ ] 变量命名清晰
   - [ ] 函数命名准确
   - [ ] 类命名恰当
   - [ ] 常量命名规范

2. **代码格式**
   - [ ] 缩进正确
   - [ ] 空格规范
   - [ ] 空行合理
   - [ ] 注释清晰

3. **代码结构**
   - [ ] 类组织合理
   - [ ] 方法组织清晰
   - [ ] 访问控制恰当
   - [ ] 错误处理完善

4. **代码质量**
   - [ ] 复杂度适中
   - [ ] 无代码重复
   - [ ] 易于测试
   - [ ] 性能良好

### 审查流程
1. **提交前检查**
   - 运行代码检查工具
   - 运行单元测试
   - 检查代码覆盖率
   - 检查代码风格

2. **审查过程**
   - 阅读代码变更
   - 检查代码质量
   - 提供反馈建议
   - 讨论改进方案

3. **审查后处理**
   - 修复问题
   - 更新代码
   - 重新审查
   - 合并代码

## 代码工具

### 静态分析
1. **SwiftLint**
   ```yaml
   # .swiftlint.yml
   disabled_rules:
     - trailing_whitespace
   
   opt_in_rules:
     - empty_count
     - closure_spacing
   
   line_length:
     warning: 120
     error: 200
   
   file_length:
     warning: 500
     error: 1000
   ```

2. **Xcode分析**
   - 使用Xcode代码分析
   - 检查编译警告
   - 检查代码异味

### 格式化工具
1. **SwiftFormat**
   ```json
   // .swiftformat
   {
     "indent": 4,
     "lineLength": 120,
     "trailingCommas": true,
     "semicolons": "never"
   }
   ```

2. **Xcode格式化**
   - 使用Xcode代码格式化
   - 自动格式化代码
   - 保持代码风格

### 测试工具
1. **XCTest**
   ```swift
   // 单元测试
   class GameManagerTests: XCTestCase {
       func testCalculateDamage() {
           let damage = gameManager.calculateDamage(attack: 10, defense: 5)
           XCTAssertEqual(damage, 5)
       }
   }
   ```

2. **代码覆盖率**
   - 检查代码覆盖率
   - 提高测试覆盖
   - 优化测试用例

## 代码最佳实践

### 设计模式
1. **单例模式**
   ```swift
   // 单例模式
   class GameManager {
       static let shared = GameManager()
       private init() {}
   }
   ```

2. **观察者模式**
   ```swift
   // 观察者模式
   class EventManager {
       func addHandler(for event: String, handler: @escaping () -> Void) {
           // 添加处理器
       }
   }
   ```

3. **策略模式**
   ```swift
   // 策略模式
   protocol AttackStrategy {
       func calculateDamage(attack: Int, defense: Int) -> Int
   }
   
   class NormalAttack: AttackStrategy {
       func calculateDamage(attack: Int, defense: Int) -> Int {
           return attack - defense
       }
   }
   ```

### 性能优化
1. **内存管理**
   ```swift
   // 使用弱引用
   weak var delegate: GameDelegate?
   
   // 使用对象池
   let pool = ObjectPool(maxSize: 100)
   
   // 使用延迟加载
   lazy var backgroundImage: SKSpriteNode = {
       return SKSpriteNode(imageNamed: "background")
   }()
   ```

2. **计算优化**
   ```swift
   // 使用缓存
   private var damageCache: [String: Int] = [:]
   
   func calculateDamage(attack: Int, defense: Int) -> Int {
       let key = "\(attack)-\(defense)"
       if let cached = damageCache[key] {
           return cached
       }
       let damage = attack - defense
       damageCache[key] = damage
       return damage
   }
   ```

### 安全性
1. **输入验证**
   ```swift
   // 输入验证
   func validateInput(_ input: String) -> Bool {
       guard !input.isEmpty else {
           return false
       }
       return true
   }
   ```

2. **错误处理**
   ```swift
   // 错误处理
   func performOperation() throws {
       guard condition else {
           throw OperationError.invalidCondition
       }
       // 执行操作
   }
   ```

## 代码维护

### 代码重构
1. **重构时机**
   - 代码重复
   - 方法过长
   - 类过大
   - 复杂度过高

2. **重构方法**
   - 提取方法
   - 提取类
   - 重命名
   - 简化条件

3. **重构验证**
   - 运行测试
   - 检查代码质量
   - 验证功能
   - 性能测试

### 代码文档
1. **文档类型**
   - API文档
   - 设计文档
   - 用户文档
   - 维护文档

2. **文档更新**
   - 代码变更时更新
   - 定期审查更新
   - 保持文档准确
   - 提供示例代码

### 代码版本
1. **版本控制**
   - 使用Git版本控制
   - 遵循Git工作流
   - 编写清晰提交信息
   - 保持代码库整洁

2. **分支管理**
   - 主分支：稳定版本
   - 开发分支：新功能开发
   - 功能分支：具体功能实现
   - 发布分支：版本发布准备

---

**最后更新**：2026年6月7日  
**规范版本**：1.0.0  
**规范状态**：已实施