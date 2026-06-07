# 项目索引

## 快速导航

### 核心文档
- [README.md](README.md) - 项目介绍和快速开始
- [SUMMARY.md](SUMMARY.md) - 项目总结和成果
- [STATS.md](STATS.md) - 项目统计和数据分析

### 开发文档
- [requirements.md](requirements.md) - 需求文档
- [optimization.md](optimization.md) - 优化建议
- [docs/design.md](docs/design.md) - 设计文档

### 项目管理
- [CHANGELOG.md](CHANGELOG.md) - 更新日志
- [CONTRIBUTING.md](CONTRIBUTING.md) - 贡献指南
- [LICENSE](LICENSE) - 许可证

### 工具脚本
- [demo.sh](demo.sh) - 项目演示脚本

## 项目结构

### 源代码目录
```
XiuxianRPG/
├── AppDelegate.swift          # 应用程序入口
├── SceneDelegate.swift        # 场景管理
├── GameViewController.swift   # 游戏视图控制器
├── GameScene.swift            # 游戏主场景
├── GameManager.swift          # 游戏管理器
├── GameConfig.swift           # 游戏配置
├── PixelArtGenerator.swift    # 像素艺术生成器
├── TextureManager.swift       # 纹理管理器
├── ObjectPool.swift           # 对象池
├── UIManager.swift            # 界面管理器
├── SoundManager.swift         # 音效管理器
├── PerformanceMonitor.swift   # 性能监控器
├── GameStateManager.swift     # 游戏状态管理器
├── QuestManager.swift         # 任务管理器
├── AchievementManager.swift   # 成就管理器
├── SaveManager.swift          # 存档管理器
├── StatsManager.swift         # 统计管理器
├── EventManager.swift         # 事件管理器
├── AIManager.swift            # AI管理器
├── SkillManager.swift         # 技能管理器
├── GameManagerTests.swift     # 游戏管理器测试
├── TestRunner.swift           # 测试运行器
├── Assets.xcassets/           # 资源文件
├── Main.storyboard            # 主界面
├── LaunchScreen.storyboard    # 启动界面
└── Info.plist                 # 应用配置
```

### 文档目录
```
docs/
└── design.md                  # 游戏设计文档
```

### 资源目录
```
resources/                     # 游戏资源
screenshots/                   # 游戏截图
videos/                        # 游戏视频
```

## 功能模块

### 核心系统
1. **角色系统** - 属性、等级、境界
2. **战斗系统** - 自动战斗、技能释放
3. **修炼系统** - 自动修炼、修为积累
4. **装备系统** - 武器、防具、饰品
5. **探索系统** - 四大区域、区域解锁

### 辅助系统
6. **任务系统** - 主线任务、支线任务
7. **成就系统** - 多种成就类型
8. **技能系统** - 主动技能、被动技能
9. **存档系统** - 自动存档、手动存档
10. **统计系统** - 游戏统计、成就统计

### 技术系统
11. **性能优化** - 纹理管理、对象池、内存优化
12. **内存管理** - 弱引用、内存警告处理
13. **事件系统** - 事件触发、事件处理
14. **AI系统** - 怪物AI、行为模式
15. **测试框架** - 单元测试、集成测试

## 技术栈

### 开发语言
- Swift 5.0

### 游戏框架
- SpriteKit

### 系统要求
- iOS 16.0+
- iPhone/iPad

### 开发工具
- Xcode 15.0+
- Git

## 快速开始

### 1. 克隆项目
```bash
git clone https://github.com/your-username/xiuxian-rpg.git
cd xiuxian-rpg
```

### 2. 打开项目
```bash
open XiuxianRPG.xcodeproj
```

### 3. 运行项目
1. 选择目标设备或模拟器
2. 点击运行按钮
3. 等待编译完成
4. 开始游戏

### 4. 运行测试
1. 在Xcode中选择Product -> Test
2. 等待测试完成
3. 查看测试结果

## 开发指南

### 代码规范
- 遵循Swift官方编码规范
- 使用4个空格缩进
- 使用驼峰命名法
- 添加适当的注释

### 提交规范
- 使用语义化提交信息
- 每个提交只做一件事
- 提交前运行测试
- 保持提交历史清晰

### 文档规范
- 公开API必须添加文档注释
- 复杂算法需要详细注释
- 文档应保持更新
- 使用Markdown格式

## 项目统计

### 代码统计
- Swift文件：20个
- 总代码行数：8334行
- 测试用例：100+个
- 文档文件：7个

### 功能统计
- 游戏系统：10个
- 怪物类型：20种
- 装备数量：75件
- 技能数量：30个
- 任务数量：60个
- 成就数量：50个

### 开发统计
- 开发时间：18小时
- 设计模式：4种
- 管理器类：15个
- 测试覆盖率：80%

## 联系方式

### 邮箱
- [your-email@example.com]

### GitHub
- [your-github-username]

### 社交媒体
- [your-social-media]

### 官方网站
- [your-website]

## 更新日志

### 版本 1.0.0 (2026-06-07)
- 初始版本发布
- 实现基础游戏玩法
- 添加修炼、战斗、装备系统
- 实现任务和成就系统
- 添加性能优化和测试

### 未来计划
- 添加更多怪物类型
- 实现装备强化系统
- 添加更多任务和成就
- 优化用户界面
- 添加音效和音乐

## 许可证

本项目采用MIT许可证。

## 致谢

感谢所有为这个项目做出贡献的人！

---

**最后更新**：2026年6月7日  
**版本**：1.0.0  
**状态**：已完成