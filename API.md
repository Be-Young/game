# API文档

## 概述

本文档描述了修仙RPG游戏的主要API接口，包括游戏管理器、任务系统、成就系统等核心模块的API。

## GameManager

游戏核心管理器，负责管理游戏状态和游戏逻辑。

### 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| `shared` | `GameManager` | 单例实例 |
| `player` | `Player` | 玩家实例 |
| `currentMonster` | `Monster?` | 当前怪物 |
| `currentArea` | `Area` | 当前区域 |

### 方法

#### getPlayer()
获取玩家实例。

```swift
func getPlayer() -> Player
```

**返回值**：玩家实例

**示例**：
```swift
let gameManager = GameManager.shared
let player = gameManager.getPlayer()
print("Player level: \(player.level)")
```

#### getPlayerHealth()
获取玩家当前生命值。

```swift
func getPlayerHealth() -> Int
```

**返回值**：当前生命值

**示例**：
```swift
let health = gameManager.getPlayerHealth()
print("Player health: \(health)")
```

#### getPlayerMaxHealth()
获取玩家最大生命值。

```swift
func getPlayerMaxHealth() -> Int
```

**返回值**：最大生命值

**示例**：
```swift
let maxHealth = gameManager.getPlayerMaxHealth()
print("Player max health: \(maxHealth)")
```

#### getPlayerAttack()
获取玩家攻击力。

```swift
func getPlayerAttack() -> Int
```

**返回值**：攻击力

**示例**：
```swift
let attack = gameManager.getPlayerAttack()
print("Player attack: \(attack)")
```

#### getPlayerDefense()
获取玩家防御力。

```swift
func getPlayerDefense() -> Int
```

**返回值**：防御力

**示例**：
```swift
let defense = gameManager.getPlayerDefense()
print("Player defense: \(defense)")
```

#### getPlayerCultivation()
获取玩家修为值。

```swift
func getPlayerCultivation() -> Int
```

**返回值**：修为值

**示例**：
```swift
let cultivation = gameManager.getPlayerCultivation()
print("Player cultivation: \(cultivation)")
```

#### getPlayerLevel()
获取玩家等级。

```swift
func getPlayerLevel() -> Int
```

**返回值**：等级

**示例**：
```swift
let level = gameManager.getPlayerLevel()
print("Player level: \(level)")
```

#### getPlayerRealm()
获取玩家境界。

```swift
func getPlayerRealm() -> String
```

**返回值**：境界名称

**示例**：
```swift
let realm = gameManager.getPlayerRealm()
print("Player realm: \(realm)")
```

#### spawnMonster()
生成新怪物。

```swift
func spawnMonster()
```

**示例**：
```swift
gameManager.spawnMonster()
```

#### playerAttack()
玩家攻击怪物。

```swift
func playerAttack() -> Int
```

**返回值**：造成的伤害值

**示例**：
```swift
let damage = gameManager.playerAttack()
print("Player dealt \(damage) damage")
```

#### monsterAttack()
怪物攻击玩家。

```swift
func monsterAttack() -> Int
```

**返回值**：造成的伤害值

**示例**：
```swift
let damage = gameManager.monsterAttack()
print("Monster dealt \(damage) damage")
```

#### isMonsterDefeated()
检查怪物是否被击败。

```swift
func isMonsterDefeated() -> Bool
```

**返回值**：是否被击败

**示例**：
```swift
if gameManager.isMonsterDefeated() {
    print("Monster defeated!")
}
```

#### isPlayerDefeated()
检查玩家是否被击败。

```swift
func isPlayerDefeated() -> Bool
```

**返回值**：是否被击败

**示例**：
```swift
if gameManager.isPlayerDefeated() {
    print("Player defeated!")
}
```

#### defeatMonster()
击败怪物，获得奖励。

```swift
func defeatMonster()
```

**示例**：
```swift
gameManager.defeatMonster()
```

#### levelUp()
玩家升级。

```swift
func levelUp()
```

**示例**：
```swift
gameManager.levelUp()
```

#### resetPlayer()
重置玩家生命值。

```swift
func resetPlayer()
```

**示例**：
```swift
gameManager.resetPlayer()
```

#### cultivate()
修炼，增加修为。

```swift
func cultivate()
```

**示例**：
```swift
gameManager.cultivate()
```

#### getCurrentArea()
获取当前区域。

```swift
func getCurrentArea() -> Area
```

**返回值**：当前区域

**示例**：
```swift
let area = gameManager.getCurrentArea()
print("Current area: \(area.name)")
```

#### moveToNextArea()
移动到下一个区域。

```swift
func moveToNextArea()
```

**示例**：
```swift
gameManager.moveToNextArea()
```

#### getAreaName()
获取当前区域名称。

```swift
func getAreaName() -> String
```

**返回值**：区域名称

**示例**：
```swift
let areaName = gameManager.getAreaName()
print("Area name: \(areaName)")
```

## QuestManager

任务管理器，负责管理游戏任务。

### 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| `shared` | `QuestManager` | 单例实例 |
| `activeQuests` | `[Quest]` | 活跃任务列表 |
| `completedQuests` | `[Quest]` | 已完成任务列表 |
| `availableQuests` | `[Quest]` | 可用任务列表 |

### 方法

#### acceptQuest()
接受任务。

```swift
func acceptQuest(_ quest: Quest) -> Bool
```

**参数**：
- `quest`：要接受的任务

**返回值**：是否接受成功

**示例**：
```swift
let questManager = QuestManager.shared
let quest = questManager.getAvailableQuests().first!
let success = questManager.acceptQuest(quest)
if success {
    print("Quest accepted!")
}
```

#### completeQuest()
完成任务。

```swift
func completeQuest(_ quest: Quest) -> QuestReward?
```

**参数**：
- `quest`：要完成的任务

**返回值**：任务奖励

**示例**：
```swift
let reward = questManager.completeQuest(quest)
if let reward = reward {
    print("Quest completed! Reward: \(reward)")
}
```

#### abandonQuest()
放弃任务。

```swift
func abandonQuest(_ quest: Quest)
```

**参数**：
- `quest`：要放弃的任务

**示例**：
```swift
questManager.abandonQuest(quest)
```

#### updateQuestProgress()
更新任务进度。

```swift
func updateQuestProgress(type: QuestType, target: String, amount: Int = 1)
```

**参数**：
- `type`：任务类型
- `target`：目标名称
- `amount`：进度数量

**示例**：
```swift
questManager.updateQuestProgress(type: .kill, target: "野狼", amount: 1)
```

#### getQuestProgress()
获取任务进度。

```swift
func getQuestProgress(_ quest: Quest) -> (current: Int, required: Int)
```

**参数**：
- `quest`：任务实例

**返回值**：当前进度和所需进度

**示例**：
```swift
let progress = questManager.getQuestProgress(quest)
print("Quest progress: \(progress.current)/\(progress.required)")
```

#### getActiveQuests()
获取活跃任务列表。

```swift
func getActiveQuests() -> [Quest]
```

**返回值**：活跃任务列表

**示例**：
```swift
let activeQuests = questManager.getActiveQuests()
print("Active quests: \(activeQuests.count)")
```

#### getCompletedQuests()
获取已完成任务列表。

```swift
func getCompletedQuests() -> [Quest]
```

**返回值**：已完成任务列表

**示例**：
```swift
let completedQuests = questManager.getCompletedQuests()
print("Completed quests: \(completedQuests.count)")
```

#### getAvailableQuests()
获取可用任务列表。

```swift
func getAvailableQuests() -> [Quest]
```

**返回值**：可用任务列表

**示例**：
```swift
let availableQuests = questManager.getAvailableQuests()
print("Available quests: \(availableQuests.count)")
```

#### isQuestActive()
检查任务是否活跃。

```swift
func isQuestActive(_ quest: Quest) -> Bool
```

**参数**：
- `quest`：任务实例

**返回值**：是否活跃

**示例**：
```swift
if questManager.isQuestActive(quest) {
    print("Quest is active")
}
```

#### isQuestCompleted()
检查任务是否完成。

```swift
func isQuestCompleted(_ quest: Quest) -> Bool
```

**参数**：
- `quest`：任务实例

**返回值**：是否完成

**示例**：
```swift
if questManager.isQuestCompleted(quest) {
    print("Quest is completed")
}
```

## AchievementManager

成就管理器，负责管理游戏成就。

### 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| `shared` | `AchievementManager` | 单例实例 |
| `achievements` | `[Achievement]` | 所有成就列表 |
| `unlockedAchievements` | `[Achievement]` | 已解锁成就列表 |

### 方法

#### checkAchievements()
检查成就解锁条件。

```swift
func checkAchievements()
```

**示例**：
```swift
AchievementManager.shared.checkAchievements()
```

#### unlockAchievement()
解锁成就。

```swift
func unlockAchievement(_ achievement: Achievement)
```

**参数**：
- `achievement`：要解锁的成就

**示例**：
```swift
let achievement = AchievementManager.shared.getAchievement(id: "level_5")
AchievementManager.shared.unlockAchievement(achievement)
```

#### getAchievements()
获取所有成就列表。

```swift
func getAchievements() -> [Achievement]
```

**返回值**：所有成就列表

**示例**：
```swift
let achievements = AchievementManager.shared.getAchievements()
print("Total achievements: \(achievements.count)")
```

#### getUnlockedAchievements()
获取已解锁成就列表。

```swift
func getUnlockedAchievements() -> [Achievement]
```

**返回值**：已解锁成就列表

**示例**：
```swift
let unlockedAchievements = AchievementManager.shared.getUnlockedAchievements()
print("Unlocked achievements: \(unlockedAchievements.count)")
```

#### getLockedAchievements()
获取未解锁成就列表。

```swift
func getLockedAchievements() -> [Achievement]
```

**返回值**：未解锁成就列表

**示例**：
```swift
let lockedAchievements = AchievementManager.shared.getLockedAchievements()
print("Locked achievements: \(lockedAchievements.count)")
```

#### getAchievementProgress()
获取成就进度。

```swift
func getAchievementProgress(_ achievement: Achievement) -> (current: Int, required: Int)
```

**参数**：
- `achievement`：成就实例

**返回值**：当前进度和所需进度

**示例**：
```swift
let progress = AchievementManager.shared.getAchievementProgress(achievement)
print("Achievement progress: \(progress.current)/\(progress.required)")
```

## SkillManager

技能管理器，负责管理游戏技能。

### 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| `shared` | `SkillManager` | 单例实例 |
| `skills` | `[String: Skill]` | 所有技能字典 |
| `playerSkills` | `[String: PlayerSkill]` | 玩家技能字典 |
| `cooldowns` | `[String: Date]` | 技能冷却字典 |

### 方法

#### learnSkill()
学习技能。

```swift
func learnSkill(skillId: String) -> Bool
```

**参数**：
- `skillId`：技能ID

**返回值**：是否学习成功

**示例**：
```swift
let success = SkillManager.shared.learnSkill(skillId: "slash")
if success {
    print("Skill learned!")
}
```

#### useSkill()
使用技能。

```swift
func useSkill(skillId: String, target: Any? = nil) -> Bool
```

**参数**：
- `skillId`：技能ID
- `target`：目标对象

**返回值**：是否使用成功

**示例**：
```swift
let success = SkillManager.shared.useSkill(skillId: "slash", target: monster)
if success {
    print("Skill used!")
}
```

#### getSkill()
获取技能信息。

```swift
func getSkill(skillId: String) -> Skill?
```

**参数**：
- `skillId`：技能ID

**返回值**：技能实例

**示例**：
```swift
if let skill = SkillManager.shared.getSkill(skillId: "slash") {
    print("Skill name: \(skill.name)")
}
```

#### getPlayerSkill()
获取玩家技能信息。

```swift
func getPlayerSkill(skillId: String) -> PlayerSkill?
```

**参数**：
- `skillId`：技能ID

**返回值**：玩家技能实例

**示例**：
```swift
if let playerSkill = SkillManager.shared.getPlayerSkill(skillId: "slash") {
    print("Skill level: \(playerSkill.level)")
}
```

#### getAvailableSkills()
获取可用技能列表。

```swift
func getAvailableSkills() -> [Skill]
```

**返回值**：可用技能列表

**示例**：
```swift
let availableSkills = SkillManager.shared.getAvailableSkills()
print("Available skills: \(availableSkills.count)")
```

#### getLearnedSkills()
获取已学习技能列表。

```swift
func getLearnedSkills() -> [PlayerSkill]
```

**返回值**：已学习技能列表

**示例**：
```swift
let learnedSkills = SkillManager.shared.getLearnedSkills()
print("Learned skills: \(learnedSkills.count)")
```

#### isSkillOnCooldown()
检查技能是否在冷却中。

```swift
func isSkillOnCooldown(skillId: String) -> Bool
```

**参数**：
- `skillId`：技能ID

**返回值**：是否在冷却中

**示例**：
```swift
if SkillManager.shared.isSkillOnCooldown(skillId: "slash") {
    print("Skill is on cooldown")
}
```

#### getSkillCooldownRemaining()
获取技能剩余冷却时间。

```swift
func getSkillCooldownRemaining(skillId: String) -> TimeInterval
```

**参数**：
- `skillId`：技能ID

**返回值**：剩余冷却时间

**示例**：
```swift
let remaining = SkillManager.shared.getSkillCooldownRemaining(skillId: "slash")
print("Cooldown remaining: \(remaining) seconds")
```

## SaveManager

存档管理器，负责管理游戏存档。

### 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| `shared` | `SaveManager` | 单例实例 |

### 方法

#### saveGame()
保存游戏。

```swift
func saveGame() -> Bool
```

**返回值**：是否保存成功

**示例**：
```swift
let success = SaveManager.shared.saveGame()
if success {
    print("Game saved!")
}
```

#### loadGame()
加载游戏。

```swift
func loadGame() -> Bool
```

**返回值**：是否加载成功

**示例**：
```swift
let success = SaveManager.shared.loadGame()
if success {
    print("Game loaded!")
}
```

#### saveToSlot()
保存到指定存档槽。

```swift
func saveToSlot(_ slot: Int) -> Bool
```

**参数**：
- `slot`：存档槽索引

**返回值**：是否保存成功

**示例**：
```swift
let success = SaveManager.shared.saveToSlot(0)
if success {
    print("Game saved to slot 0!")
}
```

#### loadFromSlot()
从指定存档槽加载。

```swift
func loadFromSlot(_ slot: Int) -> Bool
```

**参数**：
- `slot`：存档槽索引

**返回值**：是否加载成功

**示例**：
```swift
let success = SaveManager.shared.loadFromSlot(0)
if success {
    print("Game loaded from slot 0!")
}
```

#### deleteSlot()
删除指定存档槽。

```swift
func deleteSlot(_ slot: Int)
```

**参数**：
- `slot`：存档槽索引

**示例**：
```swift
SaveManager.shared.deleteSlot(0)
```

#### getSlotInfo()
获取存档槽信息。

```swift
func getSlotInfo(_ slot: Int) -> (exists: Bool, date: Date?, level: Int)?
```

**参数**：
- `slot`：存档槽索引

**返回值**：存档槽信息

**示例**：
```swift
if let info = SaveManager.shared.getSlotInfo(0) {
    print("Slot exists: \(info.exists)")
    print("Save date: \(info.date)")
    print("Player level: \(info.level)")
}
```

## StatsManager

统计管理器，负责管理游戏统计。

### 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| `shared` | `StatsManager` | 单例实例 |
| `stats` | `GameStats` | 游戏统计数据 |

### 方法

#### recordKill()
记录击杀。

```swift
func recordKill(monsterName: String, damage: Int, time: TimeInterval)
```

**参数**：
- `monsterName`：怪物名称
- `damage`：伤害值
- `time`：战斗时间

**示例**：
```swift
StatsManager.shared.recordKill(monsterName: "野狼", damage: 50, time: 10.5)
```

#### recordDeath()
记录死亡。

```swift
func recordDeath()
```

**示例**：
```swift
StatsManager.shared.recordDeath()
```

#### recordCultivation()
记录修炼。

```swift
func recordCultivation(amount: Int, time: TimeInterval)
```

**参数**：
- `amount`：修炼数量
- `time`：修炼时间

**示例**：
```swift
StatsManager.shared.recordCultivation(amount: 100, time: 60.0)
```

#### recordLevelUp()
记录升级。

```swift
func recordLevelUp(newLevel: Int)
```

**参数**：
- `newLevel`：新等级

**示例**：
```swift
StatsManager.shared.recordLevelUp(newLevel: 5)
```

#### getStats()
获取游戏统计。

```swift
func getStats() -> GameStats
```

**返回值**：游戏统计

**示例**：
```swift
let stats = StatsManager.shared.getStats()
print("Total kills: \(stats.totalKills)")
```

#### getTotalPlayTimeFormatted()
获取格式化的总游戏时间。

```swift
func getTotalPlayTimeFormatted() -> String
```

**返回值**：格式化的游戏时间

**示例**：
```swift
let playTime = StatsManager.shared.getTotalPlayTimeFormatted()
print("Total play time: \(playTime)")
```

## EventManager

事件管理器，负责管理游戏事件。

### 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| `shared` | `EventManager` | 单例实例 |

### 方法

#### addHandler()
添加事件处理器。

```swift
func addHandler(for eventName: String, handler: @escaping (Any?) -> Void)
```

**参数**：
- `eventName`：事件名称
- `handler`：事件处理器

**示例**：
```swift
EventManager.shared.addHandler(for: "playerLevelUp") { event in
    print("Player leveled up!")
}
```

#### dispatch()
分发事件。

```swift
func dispatch(_ event: GameEvent)
```

**参数**：
- `event`：游戏事件

**示例**：
```swift
EventManager.shared.dispatch(.playerLevelUp(level: 5))
```

## 数据模型

### Player
玩家数据模型。

| 属性 | 类型 | 说明 |
|------|------|------|
| `health` | `Int` | 当前生命值 |
| `maxHealth` | `Int` | 最大生命值 |
| `attack` | `Int` | 攻击力 |
| `defense` | `Int` | 防御力 |
| `cultivation` | `Int` | 修为值 |
| `level` | `Int` | 等级 |
| `realm` | `String` | 境界 |
| `mana` | `Int` | 当前法力值 |
| `maxMana` | `Int` | 最大法力值 |
| `experience` | `Int` | 经验值 |
| `gold` | `Int` | 金币 |

### Monster
怪物数据模型。

| 属性 | 类型 | 说明 |
|------|------|------|
| `name` | `String` | 怪物名称 |
| `health` | `Int` | 当前生命值 |
| `maxHealth` | `Int` | 最大生命值 |
| `attack` | `Int` | 攻击力 |
| `defense` | `Int` | 防御力 |
| `level` | `Int` | 等级 |
| `experience` | `Int` | 经验值 |

### Quest
任务数据模型。

| 属性 | 类型 | 说明 |
|------|------|------|
| `id` | `String` | 任务ID |
| `name` | `String` | 任务名称 |
| `description` | `String` | 任务描述 |
| `type` | `QuestType` | 任务类型 |
| `target` | `String` | 目标名称 |
| `targetCount` | `Int` | 目标数量 |
| `reward` | `QuestReward` | 任务奖励 |
| `levelRequirement` | `Int` | 等级要求 |
| `isActive` | `Bool` | 是否活跃 |
| `isCompleted` | `Bool` | 是否完成 |
| `progress` | `Int` | 当前进度 |

### Achievement
成就数据模型。

| 属性 | 类型 | 说明 |
|------|------|------|
| `id` | `String` | 成就ID |
| `name` | `String` | 成就名称 |
| `description` | `String` | 成就描述 |
| `type` | `AchievementType` | 成就类型 |
| `requirement` | `Int` | 完成要求 |
| `reward` | `AchievementReward` | 成就奖励 |
| `isUnlocked` | `Bool` | 是否解锁 |
| `unlockedDate` | `Date?` | 解锁日期 |

### Skill
技能数据模型。

| 属性 | 类型 | 说明 |
|------|------|------|
| `id` | `String` | 技能ID |
| `name` | `String` | 技能名称 |
| `description` | `String` | 技能描述 |
| `type` | `SkillType` | 技能类型 |
| `target` | `SkillTarget` | 技能目标 |
| `manaCost` | `Int` | 法力消耗 |
| `cooldown` | `TimeInterval` | 冷却时间 |
| `damage` | `Int` | 伤害值 |
| `healing` | `Int` | 治疗值 |
| `duration` | `TimeInterval` | 持续时间 |
| `levelRequirement` | `Int` | 等级要求 |

### Equipment
装备数据模型。

| 属性 | 类型 | 说明 |
|------|------|------|
| `name` | `String` | 装备名称 |
| `type` | `EquipmentType` | 装备类型 |
| `rarity` | `EquipmentRarity` | 装备品质 |
| `attackBonus` | `Int` | 攻击加成 |
| `defenseBonus` | `Int` | 防御加成 |
| `healthBonus` | `Int` | 生命加成 |

## 枚举类型

### QuestType
任务类型枚举。

| 枚举值 | 说明 |
|--------|------|
| `.kill` | 击杀任务 |
| `.level` | 等级任务 |
| `.explore` | 探索任务 |
| `.collect` | 收集任务 |
| `.boss` | BOSS任务 |
| `.cultivate` | 修炼任务 |

### AchievementType
成就类型枚举。

| 枚举值 | 说明 |
|--------|------|
| `.level` | 等级成就 |
| `.kill` | 击杀成就 |
| `.cultivate` | 修炼成就 |
| `.equipment` | 装备成就 |
| `.explore` | 探索成就 |
| `.quest` | 任务成就 |
| `.special` | 特殊成就 |

### SkillType
技能类型枚举。

| 枚举值 | 说明 |
|--------|------|
| `.attack` | 攻击技能 |
| `.defense` | 防御技能 |
| `.healing` | 治疗技能 |
| `.buff` | 增益技能 |
| `.debuff` | 减益技能 |
| `.utility` | 辅助技能 |
| `.ultimate` | 终极技能 |

### SkillTarget
技能目标枚举。

| 枚举值 | 说明 |
|--------|------|
| `.self_` | 自身 |
| `.singleEnemy` | 单个敌人 |
| `.allEnemies` | 所有敌人 |
| `.singleAlly` | 单个盟友 |
| `.allAllies` | 所有盟友 |
| `.area` | 区域 |

### EquipmentType
装备类型枚举。

| 枚举值 | 说明 |
|--------|------|
| `.weapon` | 武器 |
| `.armor` | 防具 |
| `.accessory` | 饰品 |

### EquipmentRarity
装备品质枚举。

| 枚举值 | 说明 |
|--------|------|
| `.common` | 凡品 |
| `.uncommon` | 灵品 |
| `.rare` | 宝品 |
| `.epic` | 仙品 |
| `.legendary` | 神品 |

## 错误处理

### 错误类型
1. **参数错误**：无效的参数
2. **状态错误**：无效的状态
3. **资源错误**：资源不足
4. **权限错误**：权限不足

### 错误处理示例
```swift
do {
    try gameManager.performAction()
} catch GameError.invalidParameter {
    print("Invalid parameter")
} catch GameError.invalidState {
    print("Invalid state")
} catch GameError.insufficientResources {
    print("Insufficient resources")
} catch {
    print("Unknown error: \(error)")
}
```

## 线程安全

### 主线程操作
所有UI操作必须在主线程执行：

```swift
DispatchQueue.main.async {
    // UI操作
    self.updateUI()
}
```

### 后台线程操作
耗时操作应在后台线程执行：

```swift
DispatchQueue.global().async {
    // 耗时操作
    self.performHeavyTask()
    
    DispatchQueue.main.async {
        // 更新UI
        self.updateUI()
    }
}
```

## 性能考虑

### 内存管理
- 使用弱引用避免循环引用
- 及时释放未使用的资源
- 使用对象池重用对象

### 计算优化
- 缓存计算结果
- 避免重复计算
- 使用高效算法

### 渲染优化
- 减少绘制调用
- 使用纹理图集
- 优化动画性能

---

**最后更新**：2026年6月7日  
**API版本**：1.0.0  
**文档状态**：已完成