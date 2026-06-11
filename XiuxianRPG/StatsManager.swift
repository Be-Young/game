import Foundation

class StatsManager {
    
    // MARK: - Singleton
    
    static let shared = StatsManager()
    
    // MARK: - Properties
    
    private var stats: GameStats
    private let defaults = UserDefaults.standard
    
    // MARK: - Initialization
    
    private init() {
        stats = GameStats()
        loadStats()
    }
    
    // MARK: - Game Stats Structure
    
    struct GameStats: Codable {
        var totalPlayTime: TimeInterval = 0
        var totalKills: Int = 0
        var totalDeaths: Int = 0
        var totalCultivations: Int = 0
        var totalLevelUps: Int = 0
        var totalQuestsCompleted: Int = 0
        var totalAchievementsUnlocked: Int = 0
        var totalGoldEarned: Int = 0
        var totalGoldSpent: Int = 0
        var totalEquipmentFound: Int = 0
        var totalAreasExplored: Int = 0
        var highestLevel: Int = 1
        var highestDamage: Int = 0
        var highestDefense: Int = 0
        var fastestKill: TimeInterval = Double.infinity
        var longestSession: TimeInterval = 0
        var totalSessions: Int = 0
        var firstPlayDate: Date?
        var lastPlayDate: Date?
        
        // Battle stats
        var totalDamageDealt: Int = 0
        var totalDamageTaken: Int = 0
        var totalCriticalHits: Int = 0
        var totalDodges: Int = 0
        
        // Cultivation stats
        var totalCultivationTime: TimeInterval = 0
        var cultivationPerSecond: Double = 0
        
        // Monster stats
        var monstersKilled: [String: Int] = [:]
        var bossesKilled: [String: Int] = [:]
        
        // Area stats
        var timeInAreas: [String: TimeInterval] = [:]
        var areasCompleted: [String: Bool] = [:]
        
        enum CodingKeys: String, CodingKey {
            case totalPlayTime, totalKills, totalDeaths, totalCultivations
            case totalLevelUps, totalQuestsCompleted, totalAchievementsUnlocked
            case totalGoldEarned, totalGoldSpent, totalEquipmentFound
            case totalAreasExplored, highestLevel, highestDamage, highestDefense
            case fastestKill, longestSession, totalSessions
            case firstPlayDate, lastPlayDate
            case totalDamageDealt, totalDamageTaken, totalCriticalHits, totalDodges
            case totalCultivationTime, cultivationPerSecond
            case monstersKilled, bossesKilled
            case timeInAreas, areasCompleted
        }
    }
    
    // MARK: - Stat Updates
    
    func recordKill(monsterName: String, damage: Int, time: TimeInterval) {
        stats.totalKills += 1
        stats.totalDamageDealt += damage
        
        // Update monster kill count
        stats.monstersKilled[monsterName, default: 0] += 1
        
        // Update fastest kill
        if time < stats.fastestKill {
            stats.fastestKill = time
        }
        
        // Update highest damage
        if damage > stats.highestDamage {
            stats.highestDamage = damage
        }
        
        saveStats()
    }
    
    func recordDeath() {
        stats.totalDeaths += 1
        saveStats()
    }
    
    func recordCultivation(amount: Int, time: TimeInterval) {
        stats.totalCultivations += amount
        stats.totalCultivationTime += time
        
        // Calculate cultivation per second
        if stats.totalCultivationTime > 0 {
            stats.cultivationPerSecond = Double(stats.totalCultivations) / stats.totalCultivationTime
        }
        
        saveStats()
    }
    
    func recordLevelUp(newLevel: Int) {
        stats.totalLevelUps += 1
        
        if newLevel > stats.highestLevel {
            stats.highestLevel = newLevel
        }
        
        saveStats()
    }
    
    func recordQuestCompleted() {
        stats.totalQuestsCompleted += 1
        saveStats()
    }
    
    func recordAchievementUnlocked() {
        stats.totalAchievementsUnlocked += 1
        saveStats()
    }
    
    func recordGoldEarned(_ amount: Int) {
        stats.totalGoldEarned += amount
        saveStats()
    }
    
    func recordGoldSpent(_ amount: Int) {
        stats.totalGoldSpent += amount
        saveStats()
    }
    
    func recordEquipmentFound() {
        stats.totalEquipmentFound += 1
        saveStats()
    }
    
    func recordAreaExplored(_ areaName: String) {
        if stats.timeInAreas[areaName] == nil {
            stats.totalAreasExplored += 1
        }
        
        stats.timeInAreas[areaName, default: 0] += 1
        saveStats()
    }
    
    func recordDamageTaken(_ damage: Int) {
        stats.totalDamageTaken += damage
        saveStats()
    }
    
    func recordCriticalHit() {
        stats.totalCriticalHits += 1
        saveStats()
    }
    
    func recordDodge() {
        stats.totalDodges += 1
        saveStats()
    }
    
    func recordSessionStart() {
        stats.totalSessions += 1
        
        if stats.firstPlayDate == nil {
            stats.firstPlayDate = Date()
        }
        
        stats.lastPlayDate = Date()
        saveStats()
    }
    
    func recordSessionEnd(duration: TimeInterval) {
        stats.totalPlayTime += duration
        
        if duration > stats.longestSession {
            stats.longestSession = duration
        }
        
        saveStats()
    }
    
    func recordBossKill(bossName: String) {
        stats.bossesKilled[bossName, default: 0] += 1
        saveStats()
    }
    
    // MARK: - Stat Queries
    
    func getTotalKills() -> Int {
        return stats.totalKills
    }
    
    func getHighestLevel() -> Int {
        return stats.highestLevel
    }
    
    func getQuestsCompleted() -> Int {
        return stats.totalQuestsCompleted
    }
    
    func getBossesKilled() -> Int {
        return stats.bossesKilled.values.reduce(0, +)
    }
    
    func getAreasExplored() -> Int {
        return stats.totalAreasExplored
    }
    
    // MARK: - Stat Queries (legacy)
    
    func getStats() -> GameStats {
        return stats
    }
    
    func getTotalPlayTimeFormatted() -> String {
        let hours = Int(stats.totalPlayTime) / 3600
        let minutes = (Int(stats.totalPlayTime) % 3600) / 60
        let seconds = Int(stats.totalPlayTime) % 60
        
        return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }
    
    func getKillDeathRatio() -> Double {
        guard stats.totalDeaths > 0 else {
            return Double(stats.totalKills)
        }
        
        return Double(stats.totalKills) / Double(stats.totalDeaths)
    }
    
    func getAverageSessionLength() -> TimeInterval {
        guard stats.totalSessions > 0 else {
            return 0
        }
        
        return stats.totalPlayTime / Double(stats.totalSessions)
    }
    
    func getMostKilledMonster() -> (name: String, count: Int)? {
        return stats.monstersKilled.max { $0.value < $1.value }
    }
    
    func getMostTimeInArea() -> (name: String, time: TimeInterval)? {
        return stats.timeInAreas.max { $0.value < $1.value }
    }
    
    func getCompletionPercentage() -> Double {
        let totalAchievements = AchievementManager.shared.getAchievements().count
        guard totalAchievements > 0 else {
            return 0
        }
        
        return Double(stats.totalAchievementsUnlocked) / Double(totalAchievements) * 100
    }
    
    // MARK: - Stat Persistence
    
    private func saveStats() {
        do {
            let data = try JSONEncoder().encode(stats)
            defaults.set(data, forKey: "gameStats")
        } catch {
            print("Failed to save stats: \(error)")
        }
    }
    
    private func loadStats() {
        guard let data = defaults.data(forKey: "gameStats") else {
            return
        }
        
        do {
            stats = try JSONDecoder().decode(GameStats.self, from: data)
        } catch {
            print("Failed to load stats: \(error)")
            stats = GameStats()
        }
    }
    
    // MARK: - Stat Reset
    
    func resetStats() {
        stats = GameStats()
        defaults.removeObject(forKey: "gameStats")
        print("Stats reset")
    }
    
    // MARK: - Stat Export
    
    func exportStats() -> String? {
        do {
            let data = try JSONEncoder().encode(stats)
            return data.base64EncodedString()
        } catch {
            print("Failed to export stats: \(error)")
            return nil
        }
    }
    
    // MARK: - Stat Import
    
    func importStats(_ base64String: String) -> Bool {
        guard let data = Data(base64Encoded: base64String) else {
            print("Invalid base64 string")
            return false
        }
        
        do {
            stats = try JSONDecoder().decode(GameStats.self, from: data)
            saveStats()
            return true
        } catch {
            print("Failed to import stats: \(error)")
            return false
        }
    }
    
    // MARK: - Stat Analysis
    
    func getStatAnalysis() -> StatAnalysis {
        let playTimeHours = stats.totalPlayTime / 3600
        let killsPerHour = playTimeHours > 0 ? Double(stats.totalKills) / playTimeHours : 0
        let cultivationsPerHour = playTimeHours > 0 ? Double(stats.totalCultivations) / playTimeHours : 0
        
        return StatAnalysis(
            totalPlayTimeHours: playTimeHours,
            killsPerHour: killsPerHour,
            cultivationsPerHour: cultivationsPerHour,
            killDeathRatio: getKillDeathRatio(),
            averageSessionLength: getAverageSessionLength(),
            completionPercentage: getCompletionPercentage(),
            mostKilledMonster: getMostKilledMonster(),
            mostTimeInArea: getMostTimeInArea(),
            highestLevel: stats.highestLevel,
            totalAchievements: stats.totalAchievementsUnlocked
        )
    }
}

// MARK: - Stat Analysis

struct StatAnalysis {
    let totalPlayTimeHours: Double
    let killsPerHour: Double
    let cultivationsPerHour: Double
    let killDeathRatio: Double
    let averageSessionLength: TimeInterval
    let completionPercentage: Double
    let mostKilledMonster: (name: String, count: Int)?
    let mostTimeInArea: (name: String, time: TimeInterval)?
    let highestLevel: Int
    let totalAchievements: Int
    
    var summary: String {
        var summary = "游戏统计分析:\n"
        summary += "- 总游戏时间: \(String(format: "%.1f", totalPlayTimeHours))小时\n"
        summary += "- 每小时击杀: \(String(format: "%.1f", killsPerHour))\n"
        summary += "- 每小时修炼: \(String(format: "%.1f", cultivationsPerHour))\n"
        summary += "- 击杀/死亡比: \(String(format: "%.2f", killDeathRatio))\n"
        summary += "- 平均会话时长: \(Int(averageSessionLength))秒\n"
        summary += "- 完成度: \(String(format: "%.1f", completionPercentage))%\n"
        summary += "- 最高等级: \(highestLevel)\n"
        summary += "- 成就数量: \(totalAchievements)\n"
        
        if let monster = mostKilledMonster {
            summary += "- 最常击杀: \(monster.name) (\(monster.count)次)\n"
        }
        
        if let area = mostTimeInArea {
            summary += "- 最常探索: \(area.name) (\(Int(area.time))次)\n"
        }
        
        return summary
    }
}

// MARK: - Stat UI

class StatUI {
    
    static func createStatPanel(title: String, value: String, position: CGPoint) -> SKNode {
        let panel = SKNode()
        panel.position = position
        
        let background = SKShapeNode(rectOf: CGSize(width: 150, height: 60))
        background.fillColor = UIColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 0.8)
        background.strokeColor = .white
        background.lineWidth = 1
        
        let titleLabel = SKLabelNode(fontNamed: "Courier")
        titleLabel.text = title
        titleLabel.fontSize = 12
        titleLabel.fontColor = .yellow
        titleLabel.position = CGPoint(x: 0, y: 15)
        
        let valueLabel = SKLabelNode(fontNamed: "Courier")
        valueLabel.text = value
        valueLabel.fontSize = 16
        valueLabel.fontColor = .white
        valueLabel.position = CGPoint(x: 0, y: -10)
        
        panel.addChild(background)
        panel.addChild(titleLabel)
        panel.addChild(valueLabel)
        
        return panel
    }
    
    static func createStatsScreen(stats: StatsManager.GameStats) -> SKNode {
        let screen = SKNode()
        
        // Title
        let title = SKLabelNode(fontNamed: "Courier")
        title.text = "游戏统计"
        title.fontSize = 24
        title.fontColor = .yellow
        title.position = CGPoint(x: 0, y: 200)
        screen.addChild(title)
        
        // Stats panels
        let statPanels = [
            createStatPanel(title: "游戏时间", value: formatTime(stats.totalPlayTime), position: CGPoint(x: -100, y: 150)),
            createStatPanel(title: "击杀数量", value: "\(stats.totalKills)", position: CGPoint(x: 100, y: 150)),
            createStatPanel(title: "死亡次数", value: "\(stats.totalDeaths)", position: CGPoint(x: -100, y: 80)),
            createStatPanel(title: "修炼次数", value: "\(stats.totalCultivations)", position: CGPoint(x: 100, y: 80)),
            createStatPanel(title: "最高等级", value: "\(stats.highestLevel)", position: CGPoint(x: -100, y: 10)),
            createStatPanel(title: "成就数量", value: "\(stats.totalAchievementsUnlocked)", position: CGPoint(x: 100, y: 10)),
            createStatPanel(title: "任务完成", value: "\(stats.totalQuestsCompleted)", position: CGPoint(x: -100, y: -60)),
            createStatPanel(title: "装备数量", value: "\(stats.totalEquipmentFound)", position: CGPoint(x: 100, y: -60))
        ]
        
        for panel in statPanels {
            screen.addChild(panel)
        }
        
        return screen
    }
    
    private static func formatTime(_ time: TimeInterval) -> String {
        let hours = Int(time) / 3600
        let minutes = (Int(time) % 3600) / 60
        let seconds = Int(time) % 60
        
        return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }
}