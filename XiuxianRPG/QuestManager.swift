import Foundation

class QuestManager {
    
    // MARK: - Singleton
    
    static let shared = QuestManager()
    
    // MARK: - Properties
    
    private var activeQuests: [Quest] = []
    private var completedQuests: [Quest] = []
    private var availableQuests: [Quest] = []
    
    // MARK: - Initialization
    
    private init() {
        setupQuests()
    }
    
    // MARK: - Setup
    
    private func setupQuests() {
        // Create initial quests
        availableQuests = [
            Quest(
                id: "kill_wolves",
                name: "猎杀野狼",
                description: "消灭5只野狼",
                type: .kill,
                target: "野狼",
                targetCount: 5,
                reward: QuestReward(experience: 50, cultivation: 20, gold: 10),
                levelRequirement: 1
            ),
            Quest(
                id: "reach_level_5",
                name: "修炼有成",
                description: "达到5级",
                type: .level,
                target: "5",
                targetCount: 1,
                reward: QuestReward(experience: 100, cultivation: 50, gold: 20),
                levelRequirement: 1
            ),
            Quest(
                id: "explore_forest",
                name: "探索幽暗森林",
                description: "探索幽暗森林区域",
                type: .explore,
                target: "幽暗森林",
                targetCount: 1,
                reward: QuestReward(experience: 75, cultivation: 30, gold: 15),
                levelRequirement: 1
            ),
            Quest(
                id: "collect_equipment",
                name: "收集装备",
                description: "收集3件装备",
                type: .collect,
                target: "equipment",
                targetCount: 3,
                reward: QuestReward(experience: 120, cultivation: 60, gold: 25),
                levelRequirement: 5
            ),
            Quest(
                id: "defeat_boss",
                name: "击败BOSS",
                description: "击败树妖BOSS",
                type: .boss,
                target: "树妖",
                targetCount: 1,
                reward: QuestReward(experience: 200, cultivation: 100, gold: 50),
                levelRequirement: 10
            )
        ]
    }
    
    // MARK: - Quest Management
    
    func acceptQuest(_ quest: Quest) -> Bool {
        guard !activeQuests.contains(where: { $0.id == quest.id }) else {
            return false
        }
        
        guard quest.levelRequirement <= GameManager.shared.getPlayerLevel() else {
            return false
        }
        
        var acceptedQuest = quest
        acceptedQuest.isActive = true
        activeQuests.append(acceptedQuest)
        
        // Remove from available quests
        availableQuests.removeAll { $0.id == quest.id }
        
        return true
    }
    
    func completeQuest(_ quest: Quest) -> QuestReward? {
        guard let index = activeQuests.firstIndex(where: { $0.id == quest.id }) else {
            return nil
        }
        
        var completedQuest = activeQuests[index]
        completedQuest.isCompleted = true
        completedQuest.completedDate = Date()
        
        // Move to completed quests
        activeQuests.remove(at: index)
        completedQuests.append(completedQuest)
        
        // Give rewards
        let reward = completedQuest.reward
        giveReward(reward)
        
        return reward
    }
    
    func abandonQuest(_ quest: Quest) {
        activeQuests.removeAll { $0.id == quest.id }
        
        // Add back to available quests if not completed
        if !completedQuests.contains(where: { $0.id == quest.id }) {
            var abandonedQuest = quest
            abandonedQuest.isActive = false
            abandonedQuest.progress = 0
            availableQuests.append(abandonedQuest)
        }
    }
    
    // MARK: - Quest Progress
    
    func updateQuestProgress(type: QuestType, target: String, amount: Int = 1) {
        for i in 0..<activeQuests.count {
            if activeQuests[i].type == type && activeQuests[i].target == target {
                activeQuests[i].progress += amount
                
                // Check if quest is complete
                if activeQuests[i].progress >= activeQuests[i].targetCount {
                    // Auto-complete quest
                    let quest = activeQuests[i]
                    _ = completeQuest(quest)
                }
            }
        }
    }
    
    func onMonsterKilled(name: String, level: Int) {
        // Kill quest
        updateQuestProgress(type: .kill, target: name)
        
        // Boss quest
        if name.contains("BOSS") {
            updateQuestProgress(type: .boss, target: name)
            EventManager.shared.dispatch(.bossDefeated(bossName: name))
        }
        
        // Update stats
        StatsManager.shared.recordKill(monsterName: name, damage: 0, time: 0)
    }
    
    func onLevelUp(level: Int) {
        // Level quest
        updateQuestProgress(type: .level, target: "\(level)")
        
        // Update stats
        StatsManager.shared.recordLevelUp(newLevel: level)
    }
    
    func onAreaChange(areaName: String) {
        // Explore quest
        updateQuestProgress(type: .explore, target: areaName)
    }
    
    func getQuestProgress(_ quest: Quest) -> (current: Int, required: Int) {
        guard let activeQuest = activeQuests.first(where: { $0.id == quest.id }) else {
            return (0, quest.targetCount)
        }
        
        return (activeQuest.progress, activeQuest.targetCount)
    }
    
    // MARK: - Quest Queries
    
    func getActiveQuests() -> [Quest] {
        return activeQuests
    }
    
    func getCompletedQuests() -> [Quest] {
        return completedQuests
    }
    
    func getAvailableQuests() -> [Quest] {
        return availableQuests.filter { $0.levelRequirement <= GameManager.shared.getPlayerLevel() }
    }
    
    func isQuestActive(_ quest: Quest) -> Bool {
        return activeQuests.contains(where: { $0.id == quest.id })
    }
    
    func isQuestCompleted(_ quest: Quest) -> Bool {
        return completedQuests.contains(where: { $0.id == quest.id })
    }
    
    // MARK: - Rewards
    
    func giveReward(_ reward: QuestReward) {
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        player.cultivation += reward.cultivation
        player.addGold(reward.gold)
        
        // Check for level up
        let requiredCultivation = player.level * 100
        if player.cultivation >= requiredCultivation {
            gameManager.levelUp()
        }
        
        // Dispatch quest completed event
        if activeQuests.contains(where: { $0.reward == reward }) {
            if let quest = activeQuests.first(where: { $0.reward == reward }) {
                EventManager.shared.dispatch(.questCompleted(questId: quest.id))
            }
        }
        
        // Update stats
        StatsManager.shared.recordQuestCompleted()
    }
    
    // MARK: - Quest Checks
    
    func checkQuests() {
        // Check for level-based quest completions
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        // Refresh available quests based on current level
        availableQuests = [
            Quest(
                id: "kill_wolves",
                name: "猎杀野狼",
                description: "消灭5只野狼",
                type: .kill,
                target: "野狼",
                targetCount: 5,
                reward: QuestReward(experience: 50, cultivation: 20, gold: 10),
                levelRequirement: 1
            ),
            Quest(
                id: "reach_level_5",
                name: "修炼有成",
                description: "达到5级",
                type: .level,
                target: "5",
                targetCount: 1,
                reward: QuestReward(experience: 100, cultivation: 50, gold: 20),
                levelRequirement: 1
            ),
            Quest(
                id: "explore_forest",
                name: "探索幽暗森林",
                description: "探索幽暗森林区域",
                type: .explore,
                target: "幽暗森林",
                targetCount: 1,
                reward: QuestReward(experience: 75, cultivation: 30, gold: 15),
                levelRequirement: 1
            ),
            Quest(
                id: "collect_equipment",
                name: "收集装备",
                description: "收集3件装备",
                type: .collect,
                target: "equipment",
                targetCount: 3,
                reward: QuestReward(experience: 120, cultivation: 60, gold: 25),
                levelRequirement: 5
            ),
            Quest(
                id: "defeat_boss",
                name: "击败BOSS",
                description: "击败树妖BOSS",
                type: .boss,
                target: "树妖",
                targetCount: 1,
                reward: QuestReward(experience: 200, cultivation: 100, gold: 50),
                levelRequirement: 10
            )
        ]
    }
    
    // MARK: - Quest Filtering
    
    func getQuests(byType type: QuestType) -> [Quest] {
        return activeQuests.filter { $0.type == type }
    }
    
    func getQuests(byLevel level: Int) -> [Quest] {
        return availableQuests.filter { $0.levelRequirement <= level }
    }
    
    // MARK: - Quest Serialization
    
    func saveQuests() {
        let defaults = UserDefaults.standard
        
        // Save active quests
        if let activeData = try? JSONEncoder().encode(activeQuests) {
            defaults.set(activeData, forKey: "activeQuests")
        }
        
        // Save completed quests
        if let completedData = try? JSONEncoder().encode(completedQuests) {
            defaults.set(completedData, forKey: "completedQuests")
        }
    }
    
    func loadQuests() {
        let defaults = UserDefaults.standard
        
        // Load active quests
        if let activeData = defaults.data(forKey: "activeQuests"),
           let quests = try? JSONDecoder().decode([Quest].self, from: activeData) {
            activeQuests = quests
        }
        
        // Load completed quests
        if let completedData = defaults.data(forKey: "completedQuests"),
           let quests = try? JSONDecoder().decode([Quest].self, from: completedData) {
            completedQuests = quests
        }
    }
}

// MARK: - Quest Model

struct Quest: Codable, Equatable {
    let id: String
    let name: String
    let description: String
    let type: QuestType
    let target: String
    let targetCount: Int
    let reward: QuestReward
    let levelRequirement: Int
    
    var isActive: Bool = false
    var isCompleted: Bool = false
    var progress: Int = 0
    var completedDate: Date?
    
    static func == (lhs: Quest, rhs: Quest) -> Bool {
        lhs.id == rhs.id
    }
    
    enum CodingKeys: String, CodingKey {
        case id, name, description, type, target, targetCount, reward, levelRequirement
        case isActive, isCompleted, progress, completedDate
    }
}

// MARK: - Quest Type

enum QuestType: String, Codable {
    case kill = "kill"
    case level = "level"
    case explore = "explore"
    case collect = "collect"
    case boss = "boss"
    case cultivate = "cultivate"
}

// MARK: - Quest Reward

struct QuestReward: Codable {
    let experience: Int
    let cultivation: Int
    let gold: Int
}

// MARK: - Quest UI

class QuestUI {
    
    static func createQuestPanel(quest: Quest) -> SKNode {
        let panel = SKNode()
        
        // Background
        let background = SKShapeNode(rectOf: CGSize(width: 300, height: 100))
        background.fillColor = UIColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 0.8)
        background.strokeColor = .white
        background.lineWidth = 1
        
        // Title
        let titleLabel = SKLabelNode(fontNamed: "Courier")
        titleLabel.text = quest.name
        titleLabel.fontSize = 16
        titleLabel.fontColor = .yellow
        titleLabel.position = CGPoint(x: 0, y: 35)
        
        // Description
        let descriptionLabel = SKLabelNode(fontNamed: "Courier")
        descriptionLabel.text = quest.description
        descriptionLabel.fontSize = 12
        descriptionLabel.fontColor = .white
        descriptionLabel.position = CGPoint(x: 0, y: 15)
        
        // Progress
        let progressLabel = SKLabelNode(fontNamed: "Courier")
        progressLabel.text = "进度: \(quest.progress)/\(quest.targetCount)"
        progressLabel.fontSize = 12
        progressLabel.fontColor = .cyan
        progressLabel.position = CGPoint(x: 0, y: -5)
        
        // Reward
        let rewardLabel = SKLabelNode(fontNamed: "Courier")
        rewardLabel.text = "奖励: +\(quest.reward.experience)经验 +\(quest.reward.cultivation)修为"
        rewardLabel.fontSize = 10
        rewardLabel.fontColor = .green
        rewardLabel.position = CGPoint(x: 0, y: -25)
        
        panel.addChild(background)
        panel.addChild(titleLabel)
        panel.addChild(descriptionLabel)
        panel.addChild(progressLabel)
        panel.addChild(rewardLabel)
        
        return panel
    }
}