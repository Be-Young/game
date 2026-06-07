import Foundation

class GameManager {
    
    // MARK: - Singleton
    
    static let shared = GameManager()
    
    // MARK: - Properties
    
    private var player: Player
    private var currentMonster: Monster?
    private var currentArea: Area
    
    // MARK: - Initialization
    
    private init() {
        player = Player()
        currentArea = ForestArea()
        spawnMonster()
    }
    
    // MARK: - Player Methods
    
    func getPlayer() -> Player {
        return player
    }
    
    func getPlayerHealth() -> Int {
        return player.health
    }
    
    func getPlayerMaxHealth() -> Int {
        return player.maxHealth
    }
    
    func getPlayerAttack() -> Int {
        return player.attack
    }
    
    func getPlayerDefense() -> Int {
        return player.defense
    }
    
    func getPlayerCultivation() -> Int {
        return player.cultivation
    }
    
    func getPlayerLevel() -> Int {
        return player.level
    }
    
    func getPlayerRealm() -> String {
        return player.realm
    }
    
    // MARK: - Monster Methods
    
    func getCurrentMonster() -> Monster? {
        return currentMonster
    }
    
    func spawnMonster() {
        // Use GameConfig to get monster configuration
        let monsterConfig = GameConfig.MonsterConfig.getMonster(for: player.level)
        let level = player.level + Int.random(in: -2...2)
        let health = monsterConfig.baseHealth + (level * 10)
        let attack = monsterConfig.baseAttack + (level * 2)
        let defense = monsterConfig.baseDefense + level
        let experience = monsterConfig.baseExperience + (level * 5)
        
        currentMonster = Monster(
            name: monsterConfig.name,
            health: health,
            attack: attack,
            defense: defense,
            level: level,
            experience: experience
        )
    }
    
    func getMonsterName() -> String {
        return currentMonster?.name ?? "无"
    }
    
    func getMonsterLevel() -> Int {
        return currentMonster?.level ?? 1
    }
    
    func getMonsterHealth() -> Int {
        return currentMonster?.health ?? 0
    }
    
    func getMonsterMaxHealth() -> Int {
        return currentMonster?.maxHealth ?? 0
    }
    
    // MARK: - Battle Methods
    
    func playerAttack() -> Int {
        guard let monster = currentMonster else { return 0 }
        
        let damage = max(1, player.attack - monster.defense)
        monster.health -= damage
        
        if monster.health <= 0 {
            return damage
        }
        
        return damage
    }
    
    func monsterAttack() -> Int {
        guard let monster = currentMonster else { return 0 }
        
        let damage = max(1, monster.attack - player.defense)
        player.health -= damage
        
        if player.health <= 0 {
            player.health = 0
        }
        
        return damage
    }
    
    func isMonsterDefeated() -> Bool {
        return currentMonster?.health ?? 0 <= 0
    }
    
    func isPlayerDefeated() -> Bool {
        return player.health <= 0
    }
    
    func defeatMonster() {
        guard let monster = currentMonster else { return }
        
        let experience = monster.experience
        player.cultivation += experience
        
        // Check for level up
        let requiredCultivation = player.level * 100
        if player.cultivation >= requiredCultivation {
            levelUp()
        }
        
        // Spawn new monster
        spawnMonster()
    }
    
    func levelUp() {
        player.level += 1
        player.cultivation = 0
        
        // Use GameConfig for level up bonuses
        let realm = GameConfig.RealmConfig.getRealm(for: player.level)
        player.maxHealth += Int(Double(GameConfig.GameSettings.healthPerLevel) * realm.healthMultiplier)
        player.health = player.maxHealth
        player.maxMana += 10
        player.mana = player.maxMana
        player.attack += Int(Double(GameConfig.GameSettings.attackPerLevel) * realm.attackMultiplier)
        player.defense += Int(Double(GameConfig.GameSettings.defensePerLevel) * realm.defenseMultiplier)
        
        // Update realm
        player.realm = realm.name
        
        // Check for new skills
        SkillManager.shared.setupPlayerSkills()
    }
    
    func resetPlayer() {
        player.health = player.maxHealth
    }
    
    // MARK: - Area Methods
    
    func getCurrentArea() -> Area {
        return currentArea
    }
    
    func moveToNextArea() {
        currentArea = currentArea.nextArea()
        spawnMonster()
    }
    
    func getAreaName() -> String {
        return currentArea.name
    }
    
    // MARK: - Cultivation Methods
    
    func cultivate() {
        player.cultivation += 1
        
        // Check for level up
        let requiredCultivation = player.level * 100
        if player.cultivation >= requiredCultivation {
            levelUp()
        }
    }
}

// MARK: - Player Class

class Player {
    var health: Int = 100
    var maxHealth: Int = 100
    var attack: Int = 10
    var defense: Int = 5
    var cultivation: Int = 0
    var level: Int = 1
    var realm: String = "炼气"
    var mana: Int = 100
    var maxMana: Int = 100
    var experience: Int = 0
    var gold: Int = 0
    
    // Equipment slots
    var weapon: Equipment?
    var armor: Equipment?
    var accessory: Equipment?
    
    func equip(_ equipment: Equipment) {
        switch equipment.type {
        case .weapon:
            weapon = equipment
        case .armor:
            armor = equipment
        case .accessory:
            accessory = equipment
        }
        
        // Apply bonuses
        attack += equipment.attackBonus
        defense += equipment.defenseBonus
        maxHealth += equipment.healthBonus
        health += equipment.healthBonus
    }
}

// MARK: - Monster Class

class Monster {
    let name: String
    var health: Int
    var maxHealth: Int
    let attack: Int
    let defense: Int
    let level: Int
    let experience: Int
    
    init(name: String, health: Int, attack: Int, defense: Int, level: Int, experience: Int) {
        self.name = name
        self.health = health
        self.maxHealth = health
        self.attack = attack
        self.defense = defense
        self.level = level
        self.experience = experience
    }
}

// MARK: - Area Class

class Area {
    let name: String
    let monsterTypes: [String]
    let baseLevel: Int
    
    init(name: String, monsterTypes: [String], baseLevel: Int) {
        self.name = name
        self.monsterTypes = monsterTypes
        self.baseLevel = baseLevel
    }
    
    func spawnMonster() -> Monster {
        let monsterName = monsterTypes.randomElement() ?? "野狼"
        let level = baseLevel + Int.random(in: 0...5)
        let health = 50 + (level * 10)
        let attack = 8 + (level * 2)
        let defense = 3 + level
        let experience = level * 10
        
        return Monster(name: monsterName, health: health, attack: attack, defense: defense, level: level, experience: experience)
    }
    
    func nextArea() -> Area {
        // Default implementation - subclasses should override
        return self
    }
}

// MARK: - Specific Areas

class ForestArea: Area {
    init() {
        super.init(name: "幽暗森林", monsterTypes: ["野狼", "毒蛇", "黑熊", "树妖"], baseLevel: 1)
    }
    
    override func nextArea() -> Area {
        return CaveArea()
    }
}

class CaveArea: Area {
    init() {
        super.init(name: "神秘洞府", monsterTypes: ["蝙蝠", "石巨人", "洞穴蜘蛛", "幽灵"], baseLevel: 10)
    }
    
    override func nextArea() -> Area {
        return MountainArea()
    }
}

class MountainArea: Area {
    init() {
        super.init(name: "仙山秘境", monsterTypes: ["仙鹤", "灵狐", "山神", "凤凰"], baseLevel: 20)
    }
    
    override func nextArea() -> Area {
        return HeavenArea()
    }
}

class HeavenArea: Area {
    init() {
        super.init(name: "天界仙域", monsterTypes: ["天兵", "仙将", "神兽", "龙王"], baseLevel: 30)
    }
    
    override func nextArea() -> Area {
        return self // End game area
    }
}

// MARK: - Equipment Class

enum EquipmentType {
    case weapon
    case armor
    case accessory
}

class Equipment {
    let name: String
    let type: EquipmentType
    let attackBonus: Int
    let defenseBonus: Int
    let healthBonus: Int
    
    init(name: String, type: EquipmentType, attackBonus: Int = 0, defenseBonus: Int = 0, healthBonus: Int = 0) {
        self.name = name
        self.type = type
        self.attackBonus = attackBonus
        self.defenseBonus = defenseBonus
        self.healthBonus = healthBonus
    }
}