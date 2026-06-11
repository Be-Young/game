import Foundation

class AchievementManager {
    
    // MARK: - Singleton
    
    static let shared = AchievementManager()
    
    // MARK: - Properties
    
    private var achievements: [Achievement] = []
    private var unlockedAchievements: [Achievement] = []
    
    // MARK: - Initialization
    
    private init() {
        setupAchievements()
    }
    
    // MARK: - Setup
    
    private func setupAchievements() {
        achievements = [
            // Level achievements
            Achievement(
                id: "level_5",
                name: "初入修仙",
                description: "达到5级",
                type: .level,
                requirement: 5,
                reward: AchievementReward(experience: 100, cultivation: 50, title: "修仙新手")
            ),
            Achievement(
                id: "level_10",
                name: "炼气有成",
                description: "达到10级",
                type: .level,
                requirement: 10,
                reward: AchievementReward(experience: 200, cultivation: 100, title: "炼气修士")
            ),
            Achievement(
                id: "level_20",
                name: "筑基成功",
                description: "达到20级",
                type: .level,
                requirement: 20,
                reward: AchievementReward(experience: 500, cultivation: 250, title: "筑基修士")
            ),
            Achievement(
                id: "level_30",
                name: "金丹大成",
                description: "达到30级",
                type: .level,
                requirement: 30,
                reward: AchievementReward(experience: 1000, cultivation: 500, title: "金丹修士")
            ),
            
            // Kill achievements
            Achievement(
                id: "kill_100",
                name: "百人斩",
                description: "击败100个敌人",
                type: .kill,
                requirement: 100,
                reward: AchievementReward(experience: 300, cultivation: 150, title: "战斗大师")
            ),
            Achievement(
                id: "kill_1000",
                name: "千人斩",
                description: "击败1000个敌人",
                type: .kill,
                requirement: 1000,
                reward: AchievementReward(experience: 1000, cultivation: 500, title: "杀神")
            ),
            
            // Cultivation achievements
            Achievement(
                id: "cultivate_1000",
                name: "勤修苦练",
                description: "修炼1000次",
                type: .cultivate,
                requirement: 1000,
                reward: AchievementReward(experience: 200, cultivation: 100, title: "修炼狂人")
            ),
            Achievement(
                id: "cultivate_10000",
                name: "修炼大师",
                description: "修炼10000次",
                type: .cultivate,
                requirement: 10000,
                reward: AchievementReward(experience: 500, cultivation: 250, title: "修炼大师")
            ),
            
            // Equipment achievements
            Achievement(
                id: "equip_legendary",
                name: "神装在手",
                description: "装备一件传说装备",
                type: .equipment,
                requirement: 1,
                reward: AchievementReward(experience: 500, cultivation: 250, title: "神装持有者")
            ),
            
            // Area achievements
            Achievement(
                id: "explore_all",
                name: "遍历山河",
                description: "探索所有区域",
                type: .explore,
                requirement: 4,
                reward: AchievementReward(experience: 1000, cultivation: 500, title: "探险家")
            ),
            
            // Quest achievements
            Achievement(
                id: "complete_10_quests",
                name: "任务达人",
                description: "完成10个任务",
                type: .quest,
                requirement: 10,
                reward: AchievementReward(experience: 300, cultivation: 150, title: "任务达人")
            ),
            
            // Special achievements
            Achievement(
                id: "first_blood",
                name: "首杀",
                description: "击败第一个敌人",
                type: .special,
                requirement: 1,
                reward: AchievementReward(experience: 50, cultivation: 25, title: "初战告捷")
            ),
            Achievement(
                id: "survive_boss",
                name: "BOSS杀手",
                description: "击败一个BOSS",
                type: .special,
                requirement: 1,
                reward: AchievementReward(experience: 200, cultivation: 100, title: "BOSS杀手")
            )
        ]
    }
    
    // MARK: - Achievement Checking
    
    func checkAchievements() {
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        let stats = StatsManager.shared
        
        for achievement in achievements {
            if unlockedAchievements.contains(where: { $0.id == achievement.id }) {
                continue
            }
            
            var isUnlocked = false
            
            switch achievement.type {
            case .level:
                isUnlocked = player.level >= achievement.requirement
            case .kill:
                isUnlocked = stats.getTotalKills() >= achievement.requirement
            case .cultivate:
                // Approximate using cultivation count
                isUnlocked = player.cultivation >= achievement.requirement
            case .equipment:
                // Check if player has legendary equipment
                if achievement.id == "equip_legendary" {
                    isUnlocked = (player.weapon?.rarity == .legendary ||
                                 player.armor?.rarity == .legendary ||
                                 player.accessory?.rarity == .legendary)
                }
            case .explore:
                isUnlocked = stats.getAreasExplored() >= achievement.requirement
            case .quest:
                isUnlocked = stats.getQuestsCompleted() >= achievement.requirement
            case .special:
                if achievement.id == "first_blood" {
                    isUnlocked = stats.getTotalKills() >= 1
                } else if achievement.id == "survive_boss" {
                    isUnlocked = stats.getBossesKilled() >= 1
                }
            }
            
            if isUnlocked {
                unlockAchievement(achievement)
            }
        }
    }
    
    func onMonsterKilled(name: String, level: Int) {
        checkAchievements()
    }
    
    func onBossDefeated(name: String) {
        checkAchievements()
    }
    
    func onAreaChange(areaName: String) {
        checkAchievements()
    }
    
    func unlockAchievement(_ achievement: Achievement) {
        guard !unlockedAchievements.contains(where: { $0.id == achievement.id }) else {
            return
        }
        
        var unlockedAchievement = achievement
        unlockedAchievement.isUnlocked = true
        unlockedAchievement.unlockedDate = Date()
        
        unlockedAchievements.append(unlockedAchievement)
        
        // Give reward
        giveReward(achievement.reward)
        
        // Show notification
        showAchievementNotification(achievement)
        
        print("Achievement unlocked: \(achievement.name)")
    }
    
    // MARK: - Rewards
    
    func giveReward(_ reward: AchievementReward) {
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        player.cultivation += reward.cultivation
        player.experience += reward.experience
        
        // Check for level up
        let requiredCultivation = player.level * 100
        if player.cultivation >= requiredCultivation {
            gameManager.levelUp()
        }
        
        // Add title if we implement title system
        // player.addTitle(reward.title)
    }
    
    // MARK: - Notifications
    
    private func showAchievementNotification(_ achievement: Achievement) {
        // This would show an in-game notification
        NotificationCenter.default.post(
            name: .achievementUnlocked,
            object: nil,
            userInfo: ["achievement": achievement]
        )
    }
    
    // MARK: - Achievement Queries
    
    func getAchievements() -> [Achievement] {
        return achievements
    }
    
    func getUnlockedAchievements() -> [Achievement] {
        return unlockedAchievements
    }
    
    func getLockedAchievements() -> [Achievement] {
        return achievements.filter { achievement in
            !unlockedAchievements.contains(where: { $0.id == achievement.id })
        }
    }
    
    func getAchievementProgress(_ achievement: Achievement) -> (current: Int, required: Int) {
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        var current = 0
        
        switch achievement.type {
        case .level:
            current = player.level
        case .kill:
            // This would need to track kill count
            current = 0
        case .cultivate:
            // This would need to track cultivation count
            current = 0
        case .equipment:
            // This would need to check equipment
            current = 0
        case .explore:
            // This would need to track explored areas
            current = 0
        case .quest:
            // This would need to track completed quests
            current = 0
        case .special:
            // Special achievements have custom logic
            current = 0
        }
        
        return (current, achievement.requirement)
    }
    
    // MARK: - Serialization
    
    func saveAchievements() {
        let defaults = UserDefaults.standard
        
        if let data = try? JSONEncoder().encode(unlockedAchievements) {
            defaults.set(data, forKey: "unlockedAchievements")
        }
    }
    
    func loadAchievements() {
        let defaults = UserDefaults.standard
        
        if let data = defaults.data(forKey: "unlockedAchievements"),
           let achievements = try? JSONDecoder().decode([Achievement].self, from: data) {
            unlockedAchievements = achievements
        }
    }
}

// MARK: - Achievement Model

struct Achievement: Codable {
    let id: String
    let name: String
    let description: String
    let type: AchievementType
    let requirement: Int
    let reward: AchievementReward
    
    var isUnlocked: Bool = false
    var unlockedDate: Date?
    
    enum CodingKeys: String, CodingKey {
        case id, name, description, type, requirement, reward
        case isUnlocked, unlockedDate
    }
}

// MARK: - Achievement Type

enum AchievementType: String, Codable {
    case level = "level"
    case kill = "kill"
    case cultivate = "cultivate"
    case equipment = "equipment"
    case explore = "explore"
    case quest = "quest"
    case special = "special"
}

// MARK: - Achievement Reward

struct AchievementReward: Codable {
    let experience: Int
    let cultivation: Int
    let title: String
}

// MARK: - Notification Names

extension Notification.Name {
    static let achievementUnlocked = Notification.Name("achievementUnlocked")
}

// MARK: - Achievement UI

class AchievementUI {
    
    static func createAchievementPanel(achievement: Achievement) -> SKNode {
        let panel = SKNode()
        
        // Background
        let background = SKShapeNode(rectOf: CGSize(width: 300, height: 80))
        background.fillColor = achievement.isUnlocked ?
            UIColor(red: 0.2, green: 0.4, blue: 0.2, alpha: 0.8) :
            UIColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 0.8)
        background.strokeColor = achievement.isUnlocked ? .yellow : .white
        background.lineWidth = achievement.isUnlocked ? 2 : 1
        
        // Icon
        let icon = SKLabelNode(fontNamed: "Courier")
        icon.text = achievement.isUnlocked ? "★" : "☆"
        icon.fontSize = 24
        icon.fontColor = achievement.isUnlocked ? .yellow : .gray
        icon.position = CGPoint(x: -120, y: 0)
        
        // Title
        let titleLabel = SKLabelNode(fontNamed: "Courier")
        titleLabel.text = achievement.name
        titleLabel.fontSize = 16
        titleLabel.fontColor = achievement.isUnlocked ? .yellow : .white
        titleLabel.position = CGPoint(x: -50, y: 20)
        
        // Description
        let descriptionLabel = SKLabelNode(fontNamed: "Courier")
        descriptionLabel.text = achievement.description
        descriptionLabel.fontSize = 12
        descriptionLabel.fontColor = .white
        descriptionLabel.position = CGPoint(x: -50, y: 0)
        
        // Progress
        let progressLabel = SKLabelNode(fontNamed: "Courier")
        if achievement.isUnlocked {
            progressLabel.text = "已解锁"
            progressLabel.fontColor = .green
        } else {
            progressLabel.text = "未解锁"
            progressLabel.fontColor = .red
        }
        progressLabel.fontSize = 12
        progressLabel.position = CGPoint(x: -50, y: -20)
        
        // Reward
        let rewardLabel = SKLabelNode(fontNamed: "Courier")
        rewardLabel.text = "奖励: +\(achievement.reward.experience)经验 +\(achievement.reward.cultivation)修为"
        rewardLabel.fontSize = 10
        rewardLabel.fontColor = .cyan
        rewardLabel.position = CGPoint(x: 50, y: -20)
        
        panel.addChild(background)
        panel.addChild(icon)
        panel.addChild(titleLabel)
        panel.addChild(descriptionLabel)
        panel.addChild(progressLabel)
        panel.addChild(rewardLabel)
        
        return panel
    }
}