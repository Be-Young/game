import Foundation

class EventManager {
    
    // MARK: - Singleton
    
    static let shared = EventManager()
    
    // MARK: - Properties
    
    private var eventHandlers: [String: [(Any?) -> Void]] = [:]
    private var eventQueue: [GameEvent] = []
    private var isProcessingEvents: Bool = false
    
    // MARK: - Initialization
    
    private init() {}
    
    // MARK: - Event Types
    
    enum GameEvent {
        case playerLevelUp(level: Int)
        case playerDeath
        case monsterKilled(name: String, level: Int)
        case questCompleted(questId: String)
        case achievementUnlocked(achievementId: String)
        case areaChanged(areaName: String)
        case equipmentEquipped(equipmentName: String)
        case cultivationMilestone(amount: Int)
        case bossDefeated(bossName: String)
        case goldChanged(amount: Int)
        case experienceGained(amount: Int)
        case damageDealt(amount: Int)
        case damageTaken(amount: Int)
        case criticalHit
        case dodge
        case gameSaved
        case gameLoaded
        case settingsChanged
        case customEvent(name: String, data: [String: Any])
        
        var name: String {
            switch self {
            case .playerLevelUp: return "playerLevelUp"
            case .playerDeath: return "playerDeath"
            case .monsterKilled: return "monsterKilled"
            case .questCompleted: return "questCompleted"
            case .achievementUnlocked: return "achievementUnlocked"
            case .areaChanged: return "areaChanged"
            case .equipmentEquipped: return "equipmentEquipped"
            case .cultivationMilestone: return "cultivationMilestone"
            case .bossDefeated: return "bossDefeated"
            case .goldChanged: return "goldChanged"
            case .experienceGained: return "experienceGained"
            case .damageDealt: return "damageDealt"
            case .damageTaken: return "damageTaken"
            case .criticalHit: return "criticalHit"
            case .dodge: return "dodge"
            case .gameSaved: return "gameSaved"
            case .gameLoaded: return "gameLoaded"
            case .settingsChanged: return "settingsChanged"
            case .customEvent(let name, _): return name
            }
        }
    }
    
    // MARK: - Event Registration
    
    func addHandler(for eventName: String, handler: @escaping (Any?) -> Void) {
        if eventHandlers[eventName] == nil {
            eventHandlers[eventName] = []
        }
        
        eventHandlers[eventName]?.append(handler)
    }
    
    func removeHandler(for eventName: String, handler: @escaping (Any?) -> Void) {
        // Note: This is a simplified version. In a real implementation,
        // you would need to compare function references, which is more complex.
    }
    
    func removeAllHandlers(for eventName: String) {
        eventHandlers.removeValue(forKey: eventName)
    }
    
    func removeAllHandlers() {
        eventHandlers.removeAll()
    }
    
    // MARK: - Event Dispatching
    
    func dispatch(_ event: GameEvent) {
        let eventName = event.name
        
        // Add to queue
        eventQueue.append(event)
        
        // Process queue if not already processing
        if !isProcessingEvents {
            processEventQueue()
        }
    }
    
    func dispatchAsync(_ event: GameEvent) {
        DispatchQueue.main.async {
            self.dispatch(event)
        }
    }
    
    private func processEventQueue() {
        guard !eventQueue.isEmpty else {
            isProcessingEvents = false
            return
        }
        
        isProcessingEvents = true
        
        let event = eventQueue.removeFirst()
        let eventName = event.name
        
        // Notify handlers
        if let handlers = eventHandlers[eventName] {
            for handler in handlers {
                handler(event)
            }
        }
        
        // Process next event
        DispatchQueue.main.async {
            self.processEventQueue()
        }
    }
    
    // MARK: - Event Queries
    
    func hasHandlers(for eventName: String) -> Bool {
        return eventHandlers[eventName]?.isEmpty == false
    }
    
    func getHandlerCount(for eventName: String) -> Int {
        return eventHandlers[eventName]?.count ?? 0
    }
    
    // MARK: - Event History
    
    private var eventHistory: [GameEvent] = []
    private let maxHistoryCount = 100
    
    func getEventHistory() -> [GameEvent] {
        return eventHistory
    }
    
    func clearEventHistory() {
        eventHistory.removeAll()
    }
    
    // MARK: - Event Statistics
    
    private var eventCounts: [String: Int] = [:]
    
    func getEventCount(for eventName: String) -> Int {
        return eventCounts[eventName] ?? 0
    }
    
    func getTotalEventCount() -> Int {
        return eventCounts.values.reduce(0, +)
    }
    
    func getMostFrequentEvent() -> (name: String, count: Int)? {
        return eventCounts.max { $0.value < $1.value }
    }
    
    // MARK: - Event Filtering
    
    func getEvents(ofType type: String) -> [GameEvent] {
        return eventHistory.filter { $0.name == type }
    }
    
    func getEvents(fromDate date: Date) -> [GameEvent] {
        // Note: GameEvent doesn't have a timestamp, so this is a simplified version
        return eventHistory
    }
    
    // MARK: - Event Serialization
    
    func saveEventHistory() {
        // Note: GameEvent is not Codable, so this is a simplified version
        print("Event history saved")
    }
    
    func loadEventHistory() {
        // Note: GameEvent is not Codable, so this is a simplified version
        print("Event history loaded")
    }
    
    // MARK: - Event Analysis
    
    func getEventAnalysis() -> EventAnalysis {
        let totalEvents = getTotalEventCount()
        let mostFrequent = getMostFrequentEvent()
        
        return EventAnalysis(
            totalEvents: totalEvents,
            mostFrequentEvent: mostFrequent,
            eventCounts: eventCounts,
            historyCount: eventHistory.count
        )
    }
}

// MARK: - Event Analysis

struct EventAnalysis {
    let totalEvents: Int
    let mostFrequentEvent: (name: String, count: Int)?
    let eventCounts: [String: Int]
    let historyCount: Int
    
    var summary: String {
        var summary = "事件统计分析:\n"
        summary += "- 总事件数: \(totalEvents)\n"
        summary += "- 历史事件数: \(historyCount)\n"
        
        if let mostFrequent = mostFrequentEvent {
            summary += "- 最频繁事件: \(mostFrequent.name) (\(mostFrequent.count)次)\n"
        }
        
        summary += "- 事件类型数: \(eventCounts.count)\n"
        
        return summary
    }
}

// MARK: - Event UI

class EventUI {
    
    static func createEventNotification(event: EventManager.GameEvent) -> SKNode {
        let notification = SKNode()
        
        // Background
        let background = SKShapeNode(rectOf: CGSize(width: 300, height: 50))
        background.fillColor = UIColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 0.8)
        background.strokeColor = .white
        background.lineWidth = 1
        
        // Icon
        let icon = SKLabelNode(fontNamed: "Courier")
        icon.text = getEventIcon(event)
        icon.fontSize = 20
        icon.fontColor = getEventColor(event)
        icon.position = CGPoint(x: -120, y: 0)
        
        // Text
        let text = SKLabelNode(fontNamed: "Courier")
        text.text = getEventText(event)
        text.fontSize = 14
        text.fontColor = .white
        text.position = CGPoint(x: 0, y: 0)
        
        notification.addChild(background)
        notification.addChild(icon)
        notification.addChild(text)
        
        return notification
    }
    
    private static func getEventIcon(_ event: EventManager.GameEvent) -> String {
        switch event {
        case .playerLevelUp: return "⬆"
        case .playerDeath: return "💀"
        case .monsterKilled: return "⚔"
        case .questCompleted: return "✓"
        case .achievementUnlocked: return "★"
        case .areaChanged: return "→"
        case .equipmentEquipped: return "🛡"
        case .cultivationMilestone: return "🔮"
        case .bossDefeated: return "👑"
        case .goldChanged: return "💰"
        case .experienceGained: return "✨"
        case .damageDealt: return "💥"
        case .damageTaken: return "🩸"
        case .criticalHit: return "⚡"
        case .dodge: return "💨"
        case .gameSaved: return "💾"
        case .gameLoaded: return "📂"
        case .settingsChanged: return "⚙"
        case .customEvent: return "📝"
        }
    }
    
    private static func getEventColor(_ event: EventManager.GameEvent) -> SKColor {
        switch event {
        case .playerLevelUp: return .yellow
        case .playerDeath: return .red
        case .monsterKilled: return .green
        case .questCompleted: return .cyan
        case .achievementUnlocked: return .yellow
        case .areaChanged: return .white
        case .equipmentEquipped: return .blue
        case .cultivationMilestone: return .purple
        case .bossDefeated: return .orange
        case .goldChanged: return .yellow
        case .experienceGained: return .cyan
        case .damageDealt: return .red
        case .damageTaken: return .red
        case .criticalHit: return .yellow
        case .dodge: return .white
        case .gameSaved: return .green
        case .gameLoaded: return .green
        case .settingsChanged: return .gray
        case .customEvent: return .white
        }
    }
    
    private static func getEventText(_ event: EventManager.GameEvent) -> String {
        switch event {
        case .playerLevelUp(let level):
            return "升级！等级 \(level)"
        case .playerDeath:
            return "你被击败了！"
        case .monsterKilled(let name, let level):
            return "击败 \(name) Lv.\(level)"
        case .questCompleted:
            return "任务完成！"
        case .achievementUnlocked:
            return "成就解锁！"
        case .areaChanged(let areaName):
            return "进入 \(areaName)"
        case .equipmentEquipped(let equipmentName):
            return "装备 \(equipmentName)"
        case .cultivationMilestone(let amount):
            return "修炼里程碑：\(amount)次"
        case .bossDefeated(let bossName):
            return "击败BOSS：\(bossName)"
        case .goldChanged(let amount):
            return amount > 0 ? "+\(amount)金币" : "\(amount)金币"
        case .experienceGained(let amount):
            return "+\(amount)经验"
        case .damageDealt(let amount):
            return "造成 \(amount) 伤害"
        case .damageTaken(let amount):
            return "受到 \(amount) 伤害"
        case .criticalHit:
            return "暴击！"
        case .dodge:
            return "闪避！"
        case .gameSaved:
            return "游戏已保存"
        case .gameLoaded:
            return "游戏已加载"
        case .settingsChanged:
            return "设置已更改"
        case .customEvent(let name, _):
            return name
        }
    }
}

// MARK: - Event-Driven Game Logic

class EventDrivenGameLogic {
    
    // MARK: - Singleton
    
    static let shared = EventDrivenGameLogic()
    
    // MARK: - Initialization
    
    private init() {
        setupEventHandlers()
    }
    
    // MARK: - Setup
    
    private func setupEventHandlers() {
        // Player level up handler
        EventManager.shared.addHandler(for: "playerLevelUp") { event in
            if case .playerLevelUp(let level) = event {
                self.handlePlayerLevelUp(level: level)
            }
        }
        
        // Monster killed handler
        EventManager.shared.addHandler(for: "monsterKilled") { event in
            if case .monsterKilled(let name, let level) = event {
                self.handleMonsterKilled(name: name, level: level)
            }
        }
        
        // Quest completed handler
        EventManager.shared.addHandler(for: "questCompleted") { event in
            if case .questCompleted(let questId) = event {
                self.handleQuestCompleted(questId: questId)
            }
        }
        
        // Achievement unlocked handler
        EventManager.shared.addHandler(for: "achievementUnlocked") { event in
            if case .achievementUnlocked(let achievementId) = event {
                self.handleAchievementUnlocked(achievementId: achievementId)
            }
        }
    }
    
    // MARK: - Event Handlers
    
    private func handlePlayerLevelUp(level: Int) {
        // Check for new quests
        QuestManager.shared.checkQuests()
        
        // Check for new achievements
        AchievementManager.shared.checkAchievements()
        
        // Update stats
        StatsManager.shared.recordLevelUp(newLevel: level)
        
        // Show notification
        showNotification("恭喜升级到 \(level) 级！")
    }
    
    private func handleMonsterKilled(name: String, level: Int) {
        // Update quest progress
        QuestManager.shared.updateQuestProgress(type: .kill, target: name)
        
        // Update stats
        StatsManager.shared.recordKill(monsterName: name, damage: 0, time: 0)
        
        // Check for boss kill
        if name.contains("BOSS") || name.contains("妖王") {
            EventManager.shared.dispatch(.bossDefeated(bossName: name))
        }
    }
    
    private func handleQuestCompleted(questId: String) {
        // Update stats
        StatsManager.shared.recordQuestCompleted()
        
        // Check for achievements
        AchievementManager.shared.checkAchievements()
        
        // Show notification
        showNotification("任务完成！")
    }
    
    private func handleAchievementUnlocked(achievementId: String) {
        // Update stats
        StatsManager.shared.recordAchievementUnlocked()
        
        // Show notification
        showNotification("成就解锁！")
    }
    
    // MARK: - Helper Methods
    
    private func showNotification(_ message: String) {
        // This would show an in-game notification
        print("Notification: \(message)")
    }
}

// MARK: - Event-Driven Game Logic Extension

extension EventDrivenGameLogic {
    
    func checkQuests() {
        // This would check if any quests are now available
        print("Checking for new quests...")
    }
}