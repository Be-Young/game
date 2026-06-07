# 性能优化指南

## 性能概述

### 性能目标
- **帧率**：60 FPS（最低30 FPS）
- **内存**：<200MB
- **CPU**：<30%
- **启动时间**：<3秒
- **电池消耗**：低

### 性能原则
- **测量优先**：先测量，后优化
- **瓶颈优先**：优先优化瓶颈
- **权衡利弊**：平衡性能和功能
- **持续优化**：持续监控和优化

## 渲染优化

### 帧率优化
1. **减少绘制调用**
   - 使用纹理图集
   - 合并相似精灵
   - 减少纹理切换

2. **优化渲染管线**
   - 使用批处理
   - 减少状态变更
   - 优化着色器

3. **减少过度绘制**
   - 使用脏矩形
   - 避免重叠绘制
   - 优化透明度

### 纹理优化
1. **纹理图集**
   ```swift
   // 使用纹理图集
   let textureAtlas = SKTextureAtlas(named: "GameAssets")
   let texture = textureAtlas.textureNamed("player")
   ```

2. **纹理压缩**
   - 使用PVRTC压缩
   - 使用ASTC压缩
   - 选择合适的格式

3. **纹理缓存**
   ```swift
   // 纹理缓存
   class TextureManager {
       static let shared = TextureManager()
       private var textureCache: [String: SKTexture] = [:]
       
       func loadTexture(named name: String) -> SKTexture {
           if let cachedTexture = textureCache[name] {
               return cachedTexture
           }
           let texture = SKTexture(imageNamed: name)
           textureCache[name] = texture
           return texture
       }
   }
   ```

### 动画优化
1. **减少关键帧**
   - 使用更少的关键帧
   - 使用插值动画
   - 避免过度动画

2. **动画复用**
   - 复用动画资源
   - 使用动画缓存
   - 避免重复创建

3. **动画优化**
   - 使用硬件加速
   - 减少动画层级
   - 优化动画更新

## 内存优化

### 内存管理
1. **对象池**
   ```swift
   // 对象池实现
   class ObjectPool<T> {
       private var pool: [T] = []
       private let maxSize: Int
       
       init(maxSize: Int) {
           self.maxSize = maxSize
       }
       
       func acquire() -> T? {
           return pool.popLast()
       }
       
       func release(_ object: T) {
           if pool.count < maxSize {
               pool.append(object)
           }
       }
   }
   ```

2. **弱引用**
   ```swift
   // 使用弱引用避免循环引用
   class GameScene: SKScene {
       weak var delegate: GameSceneDelegate?
   }
   ```

3. **延迟加载**
   ```swift
   // 延迟加载资源
   lazy var backgroundImage: SKSpriteNode = {
       return SKSpriteNode(imageNamed: "background")
   }()
   ```

### 内存泄漏检测
1. **使用Instruments**
   - Allocations：内存分配
   - Leaks：内存泄漏
   - Memory Graph：内存引用

2. **使用Xcode调试工具**
   - Memory Graph：查看内存引用
   - Debug Navigator：查看内存使用
   - Console：查看内存警告

3. **自定义内存监控**
   ```swift
   // 内存监控
   class MemoryMonitor {
       static func getMemoryUsage() -> UInt64 {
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

### 内存警告处理
```swift
// 内存警告处理
class GameViewController: UIViewController {
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        
        // 清理缓存
        TextureManager.shared.clearCache()
        
        // 释放未使用资源
        releaseUnusedResources()
    }
}
```

## CPU优化

### 算法优化
1. **时间复杂度**
   - 使用高效算法
   - 避免嵌套循环
   - 使用缓存结果

2. **空间复杂度**
   - 使用合适的数据结构
   - 避免重复数据
   - 使用压缩存储

3. **计算优化**
   ```swift
   // 使用缓存避免重复计算
   class CalculationCache {
       private var cache: [String: Any] = [:]
       
       func get<T>(key: String, calculation: () -> T) -> T {
           if let cached = cache[key] as? T {
               return cached
           }
           let result = calculation()
           cache[key] = result
           return result
       }
   }
   ```

### 多线程优化
1. **GCD使用**
   ```swift
   // 使用GCD进行多线程处理
   DispatchQueue.global().async {
       // 后台处理
       let result = self.performHeavyTask()
       
       DispatchQueue.main.async {
           // 更新UI
           self.updateUI(with: result)
       }
   }
   ```

2. **操作队列**
   ```swift
   // 使用操作队列
   let queue = OperationQueue()
   queue.maxConcurrentOperationCount = 4
   
   let operation = BlockOperation {
       // 执行操作
   }
   queue.addOperation(operation)
   ```

3. **线程安全**
   ```swift
   // 使用锁保证线程安全
   class ThreadSafeManager {
       private let lock = NSLock()
       private var data: [String: Any] = [:]
       
       func setValue(_ value: Any, forKey key: String) {
           lock.lock()
           defer { lock.unlock() }
           data[key] = value
       }
       
       func getValue(forKey key: String) -> Any? {
           lock.lock()
           defer { lock.unlock() }
           return data[key]
       }
   }
   ```

### 热点代码优化
1. **使用Instruments**
   - Time Profiler：CPU分析
   - CPU Profiler：CPU使用
   - System Trace：系统跟踪

2. **性能分析**
   - 识别热点函数
   - 分析调用栈
   - 优化关键路径

3. **代码优化**
   - 减少函数调用
   - 内联关键代码
   - 使用高效数据结构

## 网络优化

### 网络请求优化
1. **请求合并**
   ```swift
   // 合并网络请求
   class RequestBatcher {
       private var requests: [NetworkRequest] = []
       private let batchSize = 10
       
       func addRequest(_ request: NetworkRequest) {
           requests.append(request)
           if requests.count >= batchSize {
               sendBatch()
           }
       }
       
       private func sendBatch() {
           // 发送批量请求
           requests.removeAll()
       }
   }
   ```

2. **数据压缩**
   ```swift
   // 数据压缩
   func compressData(_ data: Data) -> Data? {
       return (data as NSData).compressed(using: .zlib) as Data?
   }
   ```

3. **缓存策略**
   ```swift
   // 网络缓存
   class NetworkCache {
       private let cache = NSCache<NSString, NSData>()
       
       func getData(forKey key: String) -> Data? {
           return cache.object(forKey: key as NSString) as Data?
       }
       
       func setData(_ data: Data, forKey key: String) {
           cache.setObject(data as NSData, forKey: key as NSString)
       }
   }
   ```

### 网络监控
```swift
// 网络监控
class NetworkMonitor {
    static let shared = NetworkMonitor()
    private let monitor = NWPathMonitor()
    
    func startMonitoring() {
        monitor.pathUpdateHandler = { path in
            if path.status == .satisfied {
                print("Network available")
            } else {
                print("Network unavailable")
            }
        }
        monitor.start(queue: DispatchQueue.global())
    }
}
```

## 启动优化

### 启动时间优化
1. **减少启动任务**
   - 延迟加载非关键资源
   - 异步初始化
   - 减少启动依赖

2. **优化AppDelegate**
   ```swift
   // 优化AppDelegate
   @main
   class AppDelegate: UIResponder, UIApplicationDelegate {
       func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
           // 只执行关键初始化
           setupCriticalServices()
           
           // 延迟执行非关键初始化
           DispatchQueue.main.async {
               self.setupNonCriticalServices()
           }
           
           return true
       }
   }
   ```

3. **优化首屏加载**
   - 使用启动画面
   - 预加载关键资源
   - 优化首屏渲染

### 启动监控
```swift
// 启动时间监控
class StartupMonitor {
    static var startTime: CFAbsoluteTime = 0
    
    static func start() {
        startTime = CFAbsoluteTimeGetCurrent()
    }
    
    static func end() {
        let endTime = CFAbsoluteTimeGetCurrent()
        let duration = endTime - startTime
        print("Startup time: \(duration) seconds")
    }
}
```

## 游戏特定优化

### 游戏循环优化
```swift
// 游戏循环优化
class GameLoop {
    private var lastUpdateTime: TimeInterval = 0
    private let maximumUpdateDeltaTime: TimeInterval = 1.0 / 60.0
    
    func update(_ currentTime: TimeInterval) {
        let deltaTime = currentTime - lastUpdateTime
        lastUpdateTime = currentTime
        
        // 限制deltaTime
        let clampedDeltaTime = min(deltaTime, maximumUpdateDeltaTime)
        
        // 更新游戏状态
        updateGameState(clampedDeltaTime)
        
        // 渲染游戏
        renderGame()
    }
}
```

### 碰撞检测优化
1. **空间分区**
   ```swift
   // 空间分区
   class SpatialPartitioning {
       private var grid: [[[SKNode]]] = []
       private let gridSize: Int
       
       init(gridSize: Int) {
           self.gridSize = gridSize
           initializeGrid()
       }
       
       func addObject(_ object: SKNode) {
           let gridX = Int(object.position.x) / gridSize
           let gridY = Int(object.position.y) / gridSize
           grid[gridX][gridY].append(object)
       }
       
       func getObjectsNear(_ position: CGPoint) -> [SKNode] {
           let gridX = Int(position.x) / gridSize
           let gridY = Int(position.y) / gridSize
           
           var objects: [SKNode] = []
           for x in max(0, gridX-1)...min(grid.count-1, gridX+1) {
               for y in max(0, gridY-1)...min(grid[0].count-1, gridY+1) {
                   objects.append(contentsOf: grid[x][y])
               }
           }
           return objects
       }
   }
   ```

2. **碰撞检测优化**
   ```swift
   // 碰撞检测优化
   func checkCollision(between nodeA: SKNode, and nodeB: SKNode) -> Bool {
       // 快速排除
       let distance = hypot(nodeA.position.x - nodeB.position.x, 
                           nodeA.position.y - nodeB.position.y)
       let maxDistance = max(nodeA.frame.width, nodeA.frame.height) + 
                        max(nodeB.frame.width, nodeB.frame.height)
       
       guard distance < maxDistance else {
           return false
       }
       
       // 精确检测
       return nodeA.frame.intersects(nodeB.frame)
   }
   ```

### 资源管理优化
```swift
// 资源管理优化
class ResourceManager {
    static let shared = ResourceManager()
    private var loadedResources: [String: Any] = [:]
    private let resourceQueue = DispatchQueue(label: "com.game.resourceQueue")
    
    func loadResource<T>(named name: String, type: T.Type, completion: @escaping (T?) -> Void) {
        resourceQueue.async {
            if let resource = self.loadedResources[name] as? T {
                DispatchQueue.main.async {
                    completion(resource)
                }
                return
            }
            
            // 加载资源
            let resource = self.loadResourceFromDisk(named: name, type: type)
            self.loadedResources[name] = resource
            
            DispatchQueue.main.async {
                completion(resource)
            }
        }
    }
}
```

## 性能监控

### 实时监控
```swift
// 性能监控
class PerformanceMonitor {
    static let shared = PerformanceMonitor()
    private var fpsCounter: FPSCounter = FPSCounter()
    private var memoryMonitor: MemoryMonitor = MemoryMonitor()
    private var cpuMonitor: CPUMonitor = CPUMonitor()
    
    func startMonitoring() {
        fpsCounter.start()
        memoryMonitor.start()
        cpuMonitor.start()
    }
    
    func getPerformanceReport() -> PerformanceReport {
        return PerformanceReport(
            fps: fpsCounter.currentFPS,
            memoryUsage: memoryMonitor.currentUsage,
            cpuUsage: cpuMonitor.currentUsage
        )
    }
}
```

### 性能报告
```swift
// 性能报告
struct PerformanceReport {
    let fps: Double
    let memoryUsage: UInt64
    let cpuUsage: Double
    
    var summary: String {
        return """
        Performance Report:
        - FPS: \(String(format: "%.1f", fps))
        - Memory: \(String(format: "%.2f", Double(memoryUsage) / 1024 / 1024)) MB
        - CPU: \(String(format: "%.1f", cpuUsage))%
        """
    }
}
```

## 性能测试

### 性能测试用例
```swift
// 性能测试
class PerformanceTests: XCTestCase {
    
    func testBattlePerformance() {
        measure {
            // 测试战斗性能
            for _ in 0..<100 {
                gameManager.spawnMonster()
                while !gameManager.isMonsterDefeated() {
                    _ = gameManager.playerAttack()
                }
                gameManager.defeatMonster()
            }
        }
    }
    
    func testMemoryPerformance() {
        measure {
            // 测试内存性能
            for _ in 0..<1000 {
                let sprite = SKSpriteNode(imageNamed: "test")
                sprite.removeFromParent()
            }
        }
    }
}
```

### 性能基准
```swift
// 性能基准
class PerformanceBenchmark {
    static func runBenchmark() {
        // 运行性能基准测试
        let results = runTests()
        
        // 分析结果
        let analysis = analyzeResults(results)
        
        // 生成报告
        generateReport(analysis)
    }
}
```

## 优化工具

### Instruments工具
1. **Time Profiler**：CPU分析
2. **Allocations**：内存分配
3. **Leaks**：内存泄漏
4. **Core Animation**：渲染性能
5. **Network**：网络性能

### Xcode调试工具
1. **Debug Navigator**：实时监控
2. **Memory Graph**：内存引用
3. **View Hierarchy**：视图层级
4. **Console**：日志输出

### 自定义工具
```swift
// 自定义性能工具
class PerformanceTools {
    static func measureTime(block: () -> Void) -> TimeInterval {
        let start = CFAbsoluteTimeGetCurrent()
        block()
        let end = CFAbsoluteTimeGetCurrent()
        return end - start
    }
    
    static func measureMemory(block: () -> Void) -> UInt64 {
        let before = getMemoryUsage()
        block()
        let after = getMemoryUsage()
        return after - before
    }
}
```

## 优化最佳实践

### 开发阶段
1. **性能意识**：从开始就考虑性能
2. **测量优先**：先测量，后优化
3. **持续监控**：持续监控性能
4. **代码审查**：审查性能相关代码

### 测试阶段
1. **性能测试**：定期进行性能测试
2. **压力测试**：进行压力测试
3. **兼容性测试**：测试不同设备
4. **用户测试**：收集用户反馈

### 发布阶段
1. **性能验证**：验证性能目标
2. **监控报警**：设置性能监控
3. **问题响应**：快速响应性能问题
4. **持续优化**：持续优化性能

## 常见性能问题

### 帧率问题
1. **原因**：绘制调用过多
2. **解决**：使用纹理图集，减少绘制调用

### 内存问题
1. **原因**：内存泄漏
2. **解决**：使用弱引用，及时释放资源

### CPU问题
1. **原因**：算法效率低
2. **解决**：优化算法，使用缓存

### 启动问题
1. **原因**：启动任务过多
2. **解决**：延迟加载，异步初始化

---

**最后更新**：2026年6月7日  
**性能版本**：1.0.0  
**优化状态**：已完成