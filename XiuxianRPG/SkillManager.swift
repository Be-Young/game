import Foundation

class SkillManager {
    
    // MARK: - Singleton
    
    static let shared = SkillManager()
    
    // MARK: - Properties
    
    private var skills: [String: Skill] = [:]
    private var playerSkills: [String: PlayerSkill] = [:]
    private var cooldowns: [String: Date] = [:]
    
    // MARK: - Initialization
    
    private init() {
        setupSkills()
    }
    
    // MARK: - Skill Types
    
    enum SkillType {
        case attack
        case defense
        case healing
        case buff
        case debuff
        case utility
        case ultimate
    }
    
    enum SkillTarget {
        case self_
        case singleEnemy
        case allEnemies
        case singleAlly
        case allAllies
        case area
    }
    
    // MARK: - Skill Structure
    
    struct Skill {
        let id: String
        let name: String
        let description: String
        let type: SkillType
        let target: SkillTarget
        let manaCost: Int
        let cooldown: TimeInterval
        let damage: Int
        let healing: Int
        let duration: TimeInterval
        let levelRequirement: Int
        let realmRequirement: String?
        let icon: String
        
        func canUse(level: Int, realm: String, mana: Int) -> Bool {
            guard level >= levelRequirement else { return false }
            guard mana >= manaCost else { return false }
            
            if let requiredRealm = realmRequirement {
                // Check realm hierarchy
                let realmOrder = ["炼气", "筑基", "金丹", "元婴", "化神", "合体", "大乘", "渡劫"]
                guard let currentIndex = realmOrder.firstIndex(of: realm),
                      let requiredIndex = realmOrder.firstIndex(of: requiredRealm),
                      currentIndex >= requiredIndex else {
                    return false
                }
            }
            
            return true
        }
    }
    
    struct PlayerSkill {
        let skill: Skill
        var level: Int
        var experience: Int
        var lastUsed: Date?
        
        var damageMultiplier: Double {
            return 1.0 + Double(level) * 0.1
        }
        
        var healingMultiplier: Double {
            return 1.0 + Double(level) * 0.1
        }
    }
    
    // MARK: - Setup Skills
    
    private func setupSkills() {
        // Attack skills
        skills["slash"] = Skill(
            id: "slash",
            name: "斩击",
            description: "对单个敌人造成伤害",
            type: .attack,
            target: .singleEnemy,
            manaCost: 10,
            cooldown: 2.0,
            damage: 50,
            healing: 0,
            duration: 0,
            levelRequirement: 1,
            realmRequirement: nil,
            icon: "⚔"
        )
        
        skills["fireball"] = Skill(
            id: "fireball",
            name: "火球术",
            description: "发射火球造成范围伤害",
            type: .attack,
            target: .area,
            manaCost: 25,
            cooldown: 5.0,
            damage: 100,
            healing: 0,
            duration: 0,
            levelRequirement: 5,
            realmRequirement: "炼气",
            icon: "🔥"
        )
        
        skills["lightning"] = Skill(
            id: "lightning",
            name: "雷击",
            description: "召唤雷电攻击敌人",
            type: .attack,
            target: .singleEnemy,
            manaCost: 40,
            cooldown: 8.0,
            damage: 200,
            healing: 0,
            duration: 0,
            levelRequirement: 10,
            realmRequirement: "筑基",
            icon: "⚡"
        )
        
        skills["ice_blast"] = Skill(
            id: "ice_blast",
            name: "冰冻术",
            description: "冻结敌人并造成伤害",
            type: .attack,
            target: .singleEnemy,
            manaCost: 35,
            cooldown: 6.0,
            damage: 150,
            healing: 0,
            duration: 3.0,
            levelRequirement: 8,
            realmRequirement: "炼气",
            icon: "❄"
        )
        
        // Defense skills
        skills["shield"] = Skill(
            id: "shield",
            name: "护盾",
            description: "创建一个吸收伤害的护盾",
            type: .defense,
            target: .self_,
            manaCost: 30,
            cooldown: 10.0,
            damage: 0,
            healing: 0,
            duration: 5.0,
            levelRequirement: 3,
            realmRequirement: nil,
            icon: "🛡"
        )
        
        skills["iron_skin"] = Skill(
            id: "iron_skin",
            name: "铁布衫",
            description: "暂时提高防御力",
            type: .defense,
            target: .self_,
            manaCost: 50,
            cooldown: 15.0,
            damage: 0,
            healing: 0,
            duration: 8.0,
            levelRequirement: 12,
            realmRequirement: "筑基",
            icon: "🏋"
        )
        
        // Healing skills
        skills["heal"] = Skill(
            id: "heal",
            name: "治疗",
            description: "恢复生命值",
            type: .healing,
            target: .self_,
            manaCost: 20,
            cooldown: 5.0,
            damage: 0,
            healing: 100,
            duration: 0,
            levelRequirement: 2,
            realmRequirement: nil,
            icon: "💚"
        )
        
        skills["regeneration"] = Skill(
            id: "regeneration",
            name: "回春术",
            description: "持续恢复生命值",
            type: .healing,
            target: .self_,
            manaCost: 40,
            cooldown: 12.0,
            damage: 0,
            healing: 50,
            duration: 10.0,
            levelRequirement: 7,
            realmRequirement: "炼气",
            icon: "🌿"
        )
        
        // Buff skills
        skills["strength"] = Skill(
            id: "strength",
            name: "力量增强",
            description: "暂时提高攻击力",
            type: .buff,
            target: .self_,
            manaCost: 25,
            cooldown: 20.0,
            damage: 0,
            healing: 0,
            duration: 15.0,
            levelRequirement: 4,
            realmRequirement: nil,
            icon: "💪"
        )
        
        skills["speed_up"] = Skill(
            id: "speed_up",
            name: "疾风步",
            description: "暂时提高攻击速度",
            type: .buff,
            target: .self_,
            manaCost: 30,
            cooldown: 18.0,
            damage: 0,
            healing: 0,
            duration: 12.0,
            levelRequirement: 6,
            realmRequirement: "炼气",
            icon: "💨"
        )
        
        // Debuff skills
        skills["poison"] = Skill(
            id: "poison",
            name: "毒术",
            description: "使敌人中毒持续掉血",
            type: .debuff,
            target: .singleEnemy,
            manaCost: 35,
            cooldown: 10.0,
            damage: 20,
            healing: 0,
            duration: 8.0,
            levelRequirement: 9,
            realmRequirement: "炼气",
            icon: "☠"
        )
        
        skills["weakness"] = Skill(
            id: "weakness",
            name: "虚弱",
            description: "降低敌人攻击力",
            type: .debuff,
            target: .singleEnemy,
            manaCost: 40,
            cooldown: 15.0,
            damage: 0,
            healing: 0,
            duration: 10.0,
            levelRequirement: 11,
            realmRequirement: "筑基",
            icon: "📉"
        )
        
        // Utility skills
        skills["teleport"] = Skill(
            id: "teleport",
            name: "瞬移",
            description: "瞬间移动到指定位置",
            type: .utility,
            target: .area,
            manaCost: 50,
            cooldown: 30.0,
            damage: 0,
            healing: 0,
            duration: 0,
            levelRequirement: 15,
            realmRequirement: "金丹",
            icon: "🌀"
        )
        
        skills["detect"] = Skill(
            id: "detect",
            name: "探测",
            description: "探测周围敌人和宝箱",
            type: .utility,
            target: .area,
            manaCost: 20,
            cooldown: 25.0,
            damage: 0,
            healing: 0,
            duration: 10.0,
            levelRequirement: 5,
            realmRequirement: "炼气",
            icon: "👁"
        )
        
        // Ultimate skills
        skills["meteor"] = Skill(
            id: "meteor",
            name: "陨石坠落",
            description: "召唤陨石造成巨大范围伤害",
            type: .ultimate,
            target: .allEnemies,
            manaCost: 100,
            cooldown: 60.0,
            damage: 500,
            healing: 0,
            duration: 0,
            levelRequirement: 20,
            realmRequirement: "金丹",
            icon: "☄"
        )
        
        skills["resurrection"] = Skill(
            id: "resurrection",
            name: "复活",
            description: "复活并恢复部分生命值",
            type: .ultimate,
            target: .self_,
            manaCost: 150,
            cooldown: 300.0,
            damage: 0,
            healing: 1000,
            duration: 0,
            levelRequirement: 30,
            realmRequirement: "元婴",
            icon: "✨"
        )
    }
    
    // MARK: - Skill Management
    
    func learnSkill(skillId: String) -> Bool {
        guard let skill = skills[skillId] else {
            return false
        }
        
        guard playerSkills[skillId] == nil else {
            return false // Already learned
        }
        
        let playerSkill = PlayerSkill(skill: skill, level: 1, experience: 0)
        playerSkills[skillId] = playerSkill
        
        return true
    }
    
    func useSkill(skillId: String, target: Any? = nil) -> Bool {
        guard let playerSkill = playerSkills[skillId] else {
            return false
        }
        
        // Check cooldown
        if let lastUsed = cooldowns[skillId] {
            let timeSinceLastUse = Date().timeIntervalSince(lastUsed)
            guard timeSinceLastUse >= playerSkill.skill.cooldown else {
                return false
            }
        }
        
        // Check mana
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        guard player.mana >= playerSkill.skill.manaCost else {
            return false
        }
        
        // Use mana
        player.mana -= playerSkill.skill.manaCost
        
        // Set cooldown
        cooldowns[skillId] = Date()
        
        // Apply skill effects
        applySkillEffects(playerSkill: playerSkill, target: target)
        
        // Gain skill experience
        gainSkillExperience(skillId: skillId, amount: 10)
        
        return true
    }
    
    private func applySkillEffects(playerSkill: PlayerSkill, target: Any?) {
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        switch playerSkill.skill.type {
        case .attack:
            // Apply damage to target
            if let monster = target as? Monster {
                let damage = Int(Double(playerSkill.skill.damage) * playerSkill.damageMultiplier)
                monster.health -= damage
            }
            
        case .defense:
            // Apply defense buff
            player.defense += Int(Double(playerSkill.skill.damage) * playerSkill.damageMultiplier)
            
        case .healing:
            // Apply healing
            let healing = Int(Double(playerSkill.skill.healing) * playerSkill.healingMultiplier)
            player.health = min(player.maxHealth, player.health + healing)
            
        case .buff:
            // Apply buff effects
            applyBuffEffect(playerSkill: playerSkill)
            
        case .debuff:
            // Apply debuff effects
            if let monster = target as? Monster {
                applyDebuffEffect(playerSkill: playerSkill, monster: monster)
            }
            
        case .utility:
            // Apply utility effects
            applyUtilityEffect(playerSkill: playerSkill)
            
        case .ultimate:
            // Apply ultimate effects
            applyUltimateEffect(playerSkill: playerSkill, target: target)
        }
    }
    
    private func applyBuffEffect(playerSkill: PlayerSkill) {
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        switch playerSkill.skill.id {
        case "strength":
            player.attack += Int(Double(50) * playerSkill.damageMultiplier)
        case "speed_up":
            // This would affect attack speed
            break
        default:
            break
        }
    }
    
    private func applyDebuffEffect(playerSkill: PlayerSkill, monster: Monster) {
        switch playerSkill.skill.id {
        case "poison":
            // Apply poison damage over time
            // This would need a timer system
            break
        case "weakness":
            monster.attack -= Int(Double(20) * playerSkill.damageMultiplier)
        default:
            break
        }
    }
    
    private func applyUtilityEffect(playerSkill: PlayerSkill) {
        switch playerSkill.skill.id {
        case "teleport":
            // Teleport to target location
            break
        case "detect":
            // Detect nearby enemies and chests
            break
        default:
            break
        }
    }
    
    private func applyUltimateEffect(playerSkill: PlayerSkill, target: Any?) {
        switch playerSkill.skill.id {
        case "meteor":
            // Deal damage to all enemies
            break
        case "resurrection":
            // Resurrect player
            let gameManager = GameManager.shared
            let player = gameManager.getPlayer()
            player.health = Int(Double(playerSkill.skill.healing) * playerSkill.healingMultiplier)
        default:
            break
        }
    }
    
    // MARK: - Skill Experience
    
    func gainSkillExperience(skillId: String, amount: Int) {
        guard var playerSkill = playerSkills[skillId] else {
            return
        }
        
        playerSkill.experience += amount
        
        // Check for skill level up
        let requiredExperience = playerSkill.level * 100
        if playerSkill.experience >= requiredExperience {
            playerSkill.level += 1
            playerSkill.experience = 0
        }
        
        playerSkills[skillId] = playerSkill
    }
    
    // MARK: - Skill Queries
    
    func getSkill(skillId: String) -> Skill? {
        return skills[skillId]
    }
    
    func getPlayerSkill(skillId: String) -> PlayerSkill? {
        return playerSkills[skillId]
    }
    
    func getAvailableSkills() -> [Skill] {
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        return skills.values.filter { skill in
            skill.canUse(level: player.level, realm: player.realm, mana: player.mana)
        }
    }
    
    func getLearnedSkills() -> [PlayerSkill] {
        return Array(playerSkills.values)
    }
    
    func getSkillsByType(_ type: SkillType) -> [Skill] {
        return skills.values.filter { $0.type == type }
    }
    
    func isSkillOnCooldown(skillId: String) -> Bool {
        guard let lastUsed = cooldowns[skillId] else {
            return false
        }
        
        guard let playerSkill = playerSkills[skillId] else {
            return false
        }
        
        let timeSinceLastUse = Date().timeIntervalSince(lastUsed)
        return timeSinceLastUse < playerSkill.skill.cooldown
    }
    
    func getSkillCooldownRemaining(skillId: String) -> TimeInterval {
        guard let lastUsed = cooldowns[skillId],
              let playerSkill = playerSkills[skillId] else {
            return 0
        }
        
        let timeSinceLastUse = Date().timeIntervalSince(lastUsed)
        let remaining = playerSkill.skill.cooldown - timeSinceLastUse
        
        return max(0, remaining)
    }
    
    // MARK: - Skill Persistence
    
    func saveSkills() {
        let defaults = UserDefaults.standard
        
        // Save player skills
        if let data = try? JSONEncoder().encode(Array(playerSkills.values)) {
            defaults.set(data, forKey: "playerSkills")
        }
        
        // Save cooldowns
        if let data = try? JSONEncoder().encode(cooldowns) {
            defaults.set(data, forKey: "skillCooldowns")
        }
    }
    
    func loadSkills() {
        let defaults = UserDefaults.standard
        
        // Load player skills
        if let data = defaults.data(forKey: "playerSkills"),
           let skills = try? JSONDecoder().decode([PlayerSkill].self, from: data) {
            playerSkills = [:]
            for skill in skills {
                playerSkills[skill.skill.id] = skill
            }
        }
        
        // Load cooldowns
        if let data = defaults.data(forKey: "skillCooldowns"),
           let cooldowns = try? JSONDecoder().decode([String: Date].self, from: data) {
            self.cooldowns = cooldowns
        }
    }
    
    // MARK: - Skill Reset
    
    func resetSkills() {
        playerSkills.removeAll()
        cooldowns.removeAll()
        
        let defaults = UserDefaults.standard
        defaults.removeObject(forKey: "playerSkills")
        defaults.removeObject(forKey: "skillCooldowns")
    }
}

// MARK: - Skill UI

class SkillUI {
    
    static func createSkillButton(skill: SkillManager.Skill, position: CGPoint) -> SKNode {
        let button = SKNode()
        button.position = position
        button.name = "skill_\(skill.id)"
        
        // Background
        let background = SKShapeNode(rectOf: CGSize(width: 60, height: 60))
        background.fillColor = UIColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 0.8)
        background.strokeColor = .white
        background.lineWidth = 2
        
        // Icon
        let icon = SKLabelNode(fontNamed: "Courier")
        icon.text = skill.icon
        icon.fontSize = 24
        icon.fontColor = .white
        icon.position = CGPoint(x: 0, y: 5)
        
        // Cooldown overlay
        let cooldownOverlay = SKShapeNode(rectOf: CGSize(width: 60, height: 60))
        cooldownOverlay.fillColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.5)
        cooldownOverlay.strokeColor = .clear
        cooldownOverlay.name = "cooldownOverlay"
        cooldownOverlay.isHidden = true
        
        // Mana cost label
        let manaLabel = SKLabelNode(fontNamed: "Courier")
        manaLabel.text = "\(skill.manaCost)"
        manaLabel.fontSize = 10
        manaLabel.fontColor = .cyan
        manaLabel.position = CGPoint(x: 0, y: -20)
        
        button.addChild(background)
        button.addChild(icon)
        button.addChild(cooldownOverlay)
        button.addChild(manaLabel)
        
        return button
    }
    
    static func createSkillPanel(skills: [SkillManager.Skill]) -> SKNode {
        let panel = SKNode()
        
        let background = SKShapeNode(rectOf: CGSize(width: 300, height: 100))
        background.fillColor = UIColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 0.8)
        background.strokeColor = .white
        background.lineWidth = 1
        
        let title = SKLabelNode(fontNamed: "Courier")
        title.text = "技能"
        title.fontSize = 16
        title.fontColor = .yellow
        title.position = CGPoint(x: 0, y: 35)
        
        panel.addChild(background)
        panel.addChild(title)
        
        for (index, skill) in skills.prefix(5).enumerated() {
            let button = createSkillButton(skill: skill, position: CGPoint(x: -120 + CGFloat(index) * 60, y: 0))
            panel.addChild(button)
        }
        
        return panel
    }
}

// MARK: - Skill Manager Extension for Player

extension SkillManager {
    
    func setupPlayerSkills() {
        // Learn initial skills
        learnSkill(skillId: "slash")
        learnSkill(skillId: "heal")
        
        // Learn more skills based on level
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        if player.level >= 3 {
            learnSkill(skillId: "shield")
        }
        
        if player.level >= 5 {
            learnSkill(skillId: "fireball")
        }
        
        if player.level >= 7 {
            learnSkill(skillId: "regeneration")
        }
        
        if player.level >= 10 {
            learnSkill(skillId: "lightning")
        }
    }
}