import Foundation
import GameplayKit

// MARK: - Equipment Rarity

enum EquipmentRarity: Int, Codable, Comparable {
    case common = 0
    case uncommon = 1
    case rare = 2
    case epic = 3
    case legendary = 4
    
    var color: SKColor {
        switch self {
        case .common: return .gray
        case .uncommon: return .green
        case .rare: return .blue
        case .epic: return .purple
        case .legendary: return .orange
        }
    }
    
    var colorName: String {
        switch self {
        case .common: return "灰"
        case .uncommon: return "绿"
        case .rare: return "蓝"
        case .epic: return "紫"
        case .legendary: return "橙"
        }
    }
    
    static func < (lhs: EquipmentRarity, rhs: EquipmentRarity) {
        lhs.rawValue < rhs.rawValue
    }
}

// MARK: - Player Class

class Player: Codable {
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
    
    // Inventory
    var inventory: [Equipment] = []
    var maxInventory: Int = 20
    
    // Stats tracking
    var totalDamageDealt: Int = 0
    var totalDamageTaken: Int = 0
    var totalKills: Int = 0
    var totalGoldEarned: Int = 0
    
    init() {}
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        health = try container.decodeIfPresent(Int.self, forKey: .health) ?? 100
        maxHealth = try container.decodeIfPresent(Int.self, forKey: .maxHealth) ?? 100
        attack = try container.decodeIfPresent(Int.self, forKey: .attack) ?? 10
        defense = try container.decodeIfPresent(Int.self, forKey: .defense) ?? 5
        cultivation = try container.decodeIfPresent(Int.self, forKey: .cultivation) ?? 0
        level = try container.decodeIfPresent(Int.self, forKey: .level) ?? 1
        realm = try container.decodeIfPresent(String.self, forKey: .realm) ?? "炼气"
        mana = try container.decodeIfPresent(Int.self, forKey: .mana) ?? 100
        maxMana = try container.decodeIfPresent(Int.self, forKey: .maxMana) ?? 100
        experience = try container.decodeIfPresent(Int.self, forKey: .experience) ?? 0
        gold = try container.decodeIfPresent(Int.self, forKey: .gold) ?? 0
        
        if let weaponData = try container.decodeIfPresent(Data.self, forKey: .weapon) {
            weapon = try JSONDecoder().decode(Equipment.self, from: weaponData)
        }
        if let armorData = try container.decodeIfPresent(Data.self, forKey: .armor) {
            armor = try JSONDecoder().decode(Equipment.self, from: armorData)
        }
        if let accessoryData = try container.decodeIfPresent(Data.self, forKey: .accessory) {
            accessory = try JSONDecoder().decode(Equipment.self, from: accessoryData)
        }
        
        if let inventoryData = try container.decodeIfPresent(Data.self, forKey: .inventory) {
            inventory = try JSONDecoder().decode([Equipment].self, from: inventoryData)
        }
        
        totalDamageDealt = try container.decodeIfPresent(Int.self, forKey: .totalDamageDealt) ?? 0
        totalDamageTaken = try container.decodeIfPresent(Int.self, forKey: .totalDamageTaken) ?? 0
        totalKills = try container.decodeIfPresent(Int.self, forKey: .totalKills) ?? 0
        totalGoldEarned = try container.decodeIfPresent(Int.self, forKey: .totalGoldEarned) ?? 0
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(health, forKey: .health)
        try container.encode(maxHealth, forKey: .maxHealth)
        try container.encode(attack, forKey: .attack)
        try container.encode(defense, forKey: .defense)
        try container.encode(cultivation, forKey: .cultivation)
        try container.encode(level, forKey: .level)
        try container.encode(realm, forKey: .realm)
        try container.encode(mana, forKey: .mana)
        try container.encode(maxMana, forKey: .maxMana)
        try container.encode(experience, forKey: .experience)
        try container.encode(gold, forKey: .gold)
        
        if let weapon {
            try container.encode(try JSONEncoder().encode(weapon), forKey: .weapon)
        }
        if let armor {
            try container.encode(try JSONEncoder().encode(armor), forKey: .armor)
        }
        if let accessory {
            try container.encode(try JSONEncoder().encode(accessory), forKey: .accessory)
        }
        if !inventory.isEmpty {
            try container.encode(try JSONEncoder().encode(inventory), forKey: .inventory)
        }
        
        try container.encode(totalDamageDealt, forKey: .totalDamageDealt)
        try container.encode(totalDamageTaken, forKey: .totalDamageTaken)
        try container.encode(totalKills, forKey: .totalKills)
        try container.encode(totalGoldEarned, forKey: .totalGoldEarned)
    }
    
    enum CodingKeys: String, CodingKey {
        case health, maxHealth, attack, defense, cultivation, level, realm
        case mana, maxMana, experience, gold
        case weapon, armor, accessory
        case inventory
        case totalDamageDealt, totalDamageTaken, totalKills, totalGoldEarned
    }
    
    func equip(_ equipment: Equipment) {
        // Unequip current
        unequip(equipment.type)
        
        switch equipment.type {
        case .weapon:
            weapon = equipment
        case .armor:
            armor = equipment
        case .accessory:
            accessory = equipment
        }
        
        recalcStats()
    }
    
    func unequip(_ type: EquipmentType) {
        switch type {
        case .weapon:
            if let old = weapon {
                addToInventory(old)
                weapon = nil
            }
        case .armor:
            if let old = armor {
                addToInventory(old)
                armor = nil
            }
        case .accessory:
            if let old = accessory {
                addToInventory(old)
                accessory = nil
            }
        }
        recalcStats()
    }
    
    func recalcStats() {
        // Base stats
        let baseHealth = 100 + (level - 1) * 20
        let baseAttack = 10 + (level - 1) * 5
        let baseDefense = 5 + (level - 1) * 3
        let baseMaxMana = 100 + (level - 1) * 10
        
        let realm = GameConfig.RealmConfig.getRealm(for: level)
        
        maxHealth = Int(Double(baseHealth) * realm.healthMultiplier)
        attack = Int(Double(baseAttack) * realm.attackMultiplier)
        defense = Int(Double(baseDefense) * realm.defenseMultiplier)
        maxMana = Int(Double(baseMaxMana) * realm.cultivationMultiplier)
        
        // Add equipment bonuses
        if let weapon {
            attack += weapon.attackBonus
            defense += weapon.defenseBonus
            maxHealth += weapon.healthBonus
        }
        if let armor {
            attack += armor.attackBonus
            defense += armor.defenseBonus
            maxHealth += armor.healthBonus
        }
        if let accessory {
            attack += accessory.attackBonus
            defense += accessory.defenseBonus
            maxHealth += accessory.healthBonus
        }
        
        // Clamp health
        if health > maxHealth {
            health = maxHealth
        }
    }
    
    func addToInventory(_ equipment: Equipment) {
        if inventory.count < maxInventory {
            inventory.append(equipment)
        }
    }
    
    func removeFromInventory(_ index: Int) -> Equipment? {
        guard index >= 0 && index < inventory.count else { return nil }
        return inventory.remove(at: index)
    }
    
    func heal(amount: Int) {
        health = min(maxHealth, health + amount)
    }
    
    func useMana(_ amount: Int) -> Bool {
        guard mana >= amount else { return false }
        mana -= amount
        return true
    }
    
    func addGold(_ amount: Int) {
        gold += amount
        totalGoldEarned += amount
    }
}

// MARK: - Monster Class

class Monster: Codable {
    let name: String
    var health: Int
    var maxHealth: Int
    let attack: Int
    let defense: Int
    let level: Int
    let experience: Int
    let goldReward: Int
    var isBoss: Bool = false
    
    init(name: String, health: Int, attack: Int, defense: Int, level: Int, experience: Int, goldReward: Int = 0, isBoss: Bool = false) {
        self.name = name
        self.health = health
        self.maxHealth = health
        self.attack = attack
        self.defense = defense
        self.level = level
        self.experience = experience
        self.goldReward = goldReward
        self.isBoss = isBoss
    }
}

// MARK: - Area Classes

class Area: Codable {
    let name: String
    let monsterTypes: [String]
    let baseLevel: Int
    let minLevel: Int
    
    init(name: String, monsterTypes: [String], baseLevel: Int, minLevel: Int = 1) {
        self.name = name
        self.monsterTypes = monsterTypes
        self.baseLevel = baseLevel
        self.minLevel = minLevel
    }
    
    func spawnMonster(playerLevel: Int) -> Monster {
        let monsterName = monsterTypes.randomElement() ?? "野狼"
        let level = min(playerLevel + Int.random(in: -2...2), baseLevel + 10)
        let actualLevel = max(1, level)
        let health = 50 + (actualLevel * 10)
        let attack = 8 + (actualLevel * 2)
        let defense = 3 + actualLevel
        let experience = actualLevel * 10
        let gold = Int.random(in: 5...actualLevel * 3)
        
        // 10% chance for boss
        let isBoss = Bool.random() && monsterTypes.count > 3
        
        return Monster(
            name: isBoss ? "\(name)BOSS" : monsterName,
            health: isBoss ? health * 5 : health,
            attack: isBoss ? attack * 2 : attack,
            defense: isBoss ? defense * 2 : defense,
            level: isBoss ? actualLevel + 2 : actualLevel,
            experience: isBoss ? experience * 5 : experience,
            goldReward: isBoss ? gold * 5 : gold,
            isBoss: isBoss
        )
    }
    
    func canUnlock(playerLevel: Int) -> Bool {
        return playerLevel >= minLevel
    }
    
    func nextArea() -> Area? { nil }
}

class ForestArea: Area {
    init() {
        super.init(name: "幽暗森林", monsterTypes: ["野狼", "毒蛇", "黑熊", "树妖"], baseLevel: 1, minLevel: 1)
    }
    override func nextArea() -> Area? { CaveArea() }
}

class CaveArea: Area {
    init() {
        super.init(name: "神秘洞府", monsterTypes: ["蝙蝠", "石巨人", "洞穴蜘蛛", "幽灵", "蝙蝠王"], baseLevel: 10, minLevel: 10)
    }
    override func nextArea() -> Area? { MountainArea() }
}

class MountainArea: Area {
    init() {
        super.init(name: "仙山秘境", monsterTypes: ["仙鹤", "灵狐", "山神", "凤凰", "山神BOSS"], baseLevel: 20, minLevel: 20)
    }
    override func nextArea() -> Area? { HeavenArea() }
}

class HeavenArea: Area {
    init() {
        super.init(name: "天界仙域", monsterTypes: ["天兵", "仙将", "神兽", "龙王"], baseLevel: 30, minLevel: 30)
    }
    override func nextArea() -> Area? { nil }
}

// MARK: - Equipment System

class Equipment: Codable {
    let id: String
    let name: String
    let type: EquipmentType
    let rarity: EquipmentRarity
    let attackBonus: Int
    let defenseBonus: Int
    let healthBonus: Int
    let levelRequirement: Int
    
    init(id: String = UUID().uuidString, name: String, type: EquipmentType, rarity: EquipmentRarity = .common,
         attackBonus: Int = 0, defenseBonus: Int = 0, healthBonus: Int = 0, levelRequirement: Int = 1) {
        self.id = id
        self.name = name
        self.type = type
        self.rarity = rarity
        self.attackBonus = attackBonus
        self.defenseBonus = defenseBonus
        self.healthBonus = healthBonus
        self.levelRequirement = levelRequirement
    }
}

// MARK: - Equipment Generator

class EquipmentGenerator {
    
    static func generateEquipment(for playerLevel: Int, area: Area) -> Equipment? {
        // 40% base chance to drop, +5% per area level tier
        let dropChance = 0.4 + (playerLevel / 10.0 * 0.05)
        guard Bool.random() < min(0.9, dropChance) else { return nil }
        
        // Determine rarity based on random and area level
        let rarityChance = Double.random(in: 0...1)
        var rarity: EquipmentRarity
        
        if rarityChance < 0.01 {
            rarity = .legendary
        } else if rarityChance < 0.06 {
            rarity = .epic
        } else if rarityChance < 0.20 {
            rarity = .rare
        } else if rarityChance < 0.50 {
            rarity = .uncommon
        } else {
            rarity = .common
        }
        
        // Scale bonuses based on rarity and level
        let baseMultiplier = Double(rarity.rawValue + 1)
        let levelFactor = Double(playerLevel) / 10.0
        
        let types: [EquipmentType] = [.weapon, .armor, .accessory]
        let type = types.randomElement() ?? .weapon
        
        var name = ""
        switch type {
        case .weapon:
            name = weaponName(for: rarity, area: area)
        case .armor:
            name = armorName(for: rarity, area: area)
        case .accessory:
            name = accessoryName(for: rarity, area: area)
        }
        
        let attackBonus = Int(Double.random(in: 1...5) * baseMultiplier * levelFactor)
        let defenseBonus = Int(Double.random(in: 0...3) * baseMultiplier * levelFactor)
        let healthBonus = Int(Double.random(in: 5...20) * baseMultiplier * levelFactor)
        
        return Equipment(
            name: name,
            type: type,
            rarity: rarity,
            attackBonus: attackBonus,
            defenseBonus: defenseBonus,
            healthBonus: healthBonus,
            levelRequirement: max(1, playerLevel - 5)
        )
    }
    
    private static func weaponName(for rarity: EquipmentRarity, area: Area) -> String {
        let common: [String] = ["铁剑", "木杖", "石刀"]
        let uncommon: [String] = ["精钢剑", "灵木杖", "寒铁刀"]
        let rare: [String] = ["玄铁剑", "灵竹杖", "霜刃"]
        let epic: [String] = ["诛仙剑", "昆仑杖", "寒冰诀"]
        let legendary: [String] = ["诛仙", "昆仑", "冰魄"]
        
        let pool: [String]
        switch rarity {
        case .common: pool = common
        case .uncommon: pool = uncommon
        case .rare: pool = rare
        case .epic: pool = epic
        case .legendary: pool = legendary
        }
        
        return pool.randomElement() ?? "神秘武器"
    }
    
    private static func armorName(for rarity: EquipmentRarity, area: Area) -> String {
        let common: [String] = ["布甲", "皮甲", "木盾"]
        let uncommon: [String] = ["铁甲", "鳞甲", "石盾"]
        let rare: [String] = ["玄铁甲", "灵鳞甲", "寒铁盾"]
        let epic: [String] = ["仙甲", "龙鳞甲", "法宝盾"]
        let legendary: [String] = ["天罡甲", "龙甲", "法宝"]
        
        let pool: [String]
        switch rarity {
        case .common: pool = common
        case .uncommon: pool = uncommon
        case .rare: pool = rare
        case .epic: pool = epic
        case .legendary: pool = legendary
        }
        
        return pool.randomElement() ?? "神秘护甲"
    }
    
    private static func accessoryName(for rarity: EquipmentRarity, area: Area) -> String {
        let common: [String] = ["石戒指", "木项链", "铜腰带"]
        let uncommon: [String] = ["银戒指", "玉项链", "铁腰带"]
        let rare: [String] = ["灵戒", "灵珠", "灵腰带"]
        let epic: [String] = ["仙戒", "龙珠", "仙腰带"]
        let legendary: [String] = ["仙宝戒", "龙珠", "仙腰带"]
        
        let pool: [String]
        switch rarity {
        case .common: pool = common
        case .uncommon: pool = uncommon
        case .rare: pool = rare
        case .epic: pool = epic
        case .legendary: pool = legendary
        }
        
        return pool.randomElement() ?? "神秘饰品"
    }
}

// MARK: - GameManager

class GameManager {
    
    // MARK: - Singleton
    
    static let shared = GameManager()
    
    // MARK: - Properties
    
    private var player: Player
    private var currentMonster: Monster?
    private var currentArea: Area
    private var areas: [Area]
    private var isAutoBattle: Bool = false
    private var battleInterval: TimeInterval = 1.0
    private var lastBattleTime: Date = Date()
    
    // MARK: - Initialization
    
    private init() {
        player = Player()
        currentArea = ForestArea()
        areas = [ForestArea(), CaveArea(), MountainArea(), HeavenArea()]
        spawnMonster()
    }
    
    // MARK: - Player Access
    
    func getPlayer() -> Player {
        return player
    }
    
    // MARK: - Player Methods
    
    func getPlayerHealth() -> Int { player.health }
    func getPlayerMaxHealth() -> Int { player.maxHealth }
    func getPlayerAttack() -> Int { player.attack }
    func getPlayerDefense() -> Int { player.defense }
    func getPlayerCultivation() -> Int { player.cultivation }
    func getPlayerLevel() -> Int { player.level }
    func getPlayerRealm() -> String { player.realm }
    func getPlayerMana() -> Int { player.mana }
    func getPlayerMaxMana() -> Int { player.maxMana }
    func getPlayerGold() -> Int { player.gold }
    
    // MARK: - Monster Methods
    
    func getCurrentMonster() -> Monster? { currentMonster }
    
    func getMonsterName() -> String { currentMonster?.name ?? "无" }
    func getMonsterLevel() -> Int { currentMonster?.level ?? 1 }
    func getMonsterHealth() -> Int { currentMonster?.health ?? 0 }
    func getMonsterMaxHealth() -> Int { currentMonster?.maxHealth ?? 0 }
    func getMonsterAttack() -> Int { currentMonster?.attack ?? 0 }
    func getMonsterDefense() -> Int { currentMonster?.defense ?? 0 }
    func getMonsterIsBoss() -> Bool { currentMonster?.isBoss ?? false }
    
    func spawnMonster() {
        currentMonster = currentArea.spawnMonster(playerLevel: player.level)
    }
    
    // MARK: - Battle Methods
    
    func playerAttack() -> Int {
        guard let monster = currentMonster, monster.health > 0 else { return 0 }
        
        // Base damage calculation
        let baseDamage = max(1, player.attack - monster.defense)
        
        // Critical hit chance: 10% + 1% per level above 10
        let critChance = 0.1 + Double(max(0, player.level - 10)) * 0.01
        var isCrit = Bool.random() && Bool.random() < critChance
        var damage = baseDamage
        
        if isCrit {
            damage = Int(Double(baseDamage) * 2.0)
        }
        
        monster.health -= damage
        player.totalDamageDealt += damage
        
        return damage
    }
    
    func monsterAttack() -> Int {
        guard let monster = currentMonster, monster.health > 0 else { return 0 }
        
        let baseDamage = max(1, monster.attack - player.defense)
        var damage = baseDamage
        
        // Dodge chance: 5% + 0.5% per level
        let dodgeChance = 0.05 + Double(player.level) * 0.005
        if Bool.random() < min(0.3, dodgeChance) {
            return 0
        }
        
        // Boss bonus attack
        if monster.isBoss {
            damage = Int(Double(damage) * 1.5)
        }
        
        player.health -= damage
        player.totalDamageTaken += damage
        
        if player.health < 0 {
            player.health = 0
        }
        
        return damage
    }
    
    func useSkill(_ skillId: String) -> Int {
        let skillInfo = SkillManager.shared.getSkillInfo(skillId: skillId)
        guard let info = skillInfo else { return 0 }
        
        // Check mana
        guard player.mana >= info.manaCost else { return 0 }
        
        // Use mana
        player.useMana(info.manaCost)
        
        // Check cooldown
        guard !SkillManager.shared.isOnCooldown(skillId: skillId) else { return 0 }
        
        // Calculate damage/healing
        let damage = calculateSkillDamage(skillId: skillId)
        
        // Apply cooldown
        SkillManager.shared.useSkill(skillId: skillId)
        
        // Dispatch event
        EventManager.shared.dispatch(.customEvent(name: "skillUsed", data: ["skillId": skillId, "damage": damage]))
        
        return damage
    }
    
    private func calculateSkillDamage(skillId: String) -> Int {
        guard let info = SkillManager.shared.getSkillInfo(skillId: skillId) else { return 0 }
        
        let base = Double(player.attack) * info.powerMultiplier
        var damage = Int(base)
        
        // Boss bonus
        if currentMonster?.isBoss == true {
            damage = Int(Double(damage) * 1.2)
        }
        
        return max(1, damage)
    }
    
    func isMonsterDefeated() -> Bool {
        return currentMonster?.health ?? 0 <= 0
    }
    
    func isPlayerDefeated() -> Bool {
        return player.health <= 0
    }
    
    func defeatMonster() {
        guard let monster = currentMonster else { return }
        
        // Gain experience and gold
        player.cultivation += monster.experience
        player.addGold(monster.goldReward)
        player.totalKills += 1
        
        // Auto-battle: try to equip new equipment
        if isAutoBattle {
            tryAutoEquip()
        }
        
        // Check level up
        checkLevelUp()
        
        // Dispatch events
        EventManager.shared.dispatch(.monsterKilled(name: monster.name, level: monster.level))
        StatsManager.shared.recordKill(monsterName: monster.name, damage: player.totalDamageDealt, time: 0)
        
        if monster.isBoss {
            EventManager.shared.dispatch(.bossDefeated(bossName: monster.name))
            StatsManager.shared.recordBossKill(bossName: monster.name)
        }
        
        // Check achievements
        AchievementManager.shared.onMonsterKilled(name: monster.name, level: monster.level)
        
        // Update quest progress
        QuestManager.shared.onMonsterKilled(name: monster.name, level: monster.level)
        
        // Spawn new monster
        spawnMonster()
    }
    
    func playerDied() {
        // Reset health
        player.health = player.maxHealth
        
        // Gold penalty: lose 10% gold
        let penalty = player.gold / 10
        player.gold = max(0, player.gold - penalty)
        
        // Restart battle
        spawnMonster()
    }
    
    // MARK: - Cultivation
    
    func cultivate() {
        player.cultivation += 1
        
        // Check level up
        checkLevelUp()
    }
    
    // MARK: - Level Up
    
    func checkLevelUp() {
        let requiredCultivation = player.level * 100
        while player.cultivation >= requiredCultivation {
            levelUp()
        }
    }
    
    func levelUp() {
        player.level += 1
        player.cultivation = player.cultivation - (player.level * 100)
        
        // Update realm
        let realm = GameConfig.RealmConfig.getRealm(for: player.level)
        player.realm = realm.name
        
        // Recalculate stats with new realm
        player.recalcStats()
        
        // Check for new skills
        SkillManager.shared.setupPlayerSkills()
        
        // Dispatch level up event
        EventManager.shared.dispatch(.playerLevelUp(level: player.level))
        
        // Update achievements
        AchievementManager.shared.checkAchievements()
        
        // Update quests
        QuestManager.shared.onLevelUp(level: player.level)
        
        // Log
        print("Level up! Now level \(player.level), realm: \(player.realm)")
    }
    
    // MARK: - Area Methods
    
    func getCurrentArea() -> Area { currentArea }
    func getAreaName() -> String { currentArea.name }
    
    func getNextArea() -> Area? {
        return currentArea.nextArea()
    }
    
    func canMoveToNextArea() -> Bool {
        guard let next = currentArea.nextArea() else { return false }
        return next.canUnlock(playerLevel: player.level)
    }
    
    func moveToNextArea() {
        guard let next = currentArea.nextArea(), next.canUnlock(playerLevel: player.level) else { return }
        currentArea = next
        spawnMonster()
        
        EventManager.shared.dispatch(.areaChanged(areaName: currentArea.name))
        StatsManager.shared.recordAreaExplored(currentArea.name)
        QuestManager.shared.onAreaChange(areaName: currentArea.name)
        AchievementManager.shared.onAreaChange(areaName: currentArea.name)
    }
    
    // MARK: - Auto Equip
    
    private func tryAutoEquip() {
        for type in [EquipmentType.weapon, .armor, .accessory] {
            if let bestItem = getBestEquipment(for: type) {
                let currentBonus: Int
                switch type {
                case .weapon:
                    currentBonus = player.weapon?.attackBonus ?? 0
                case .armor:
                    currentBonus = player.armor?.defenseBonus ?? 0
                case .accessory:
                    currentBonus = (player.accessory?.attackBonus ?? 0) + (player.accessory?.defenseBonus ?? 0)
                }
                
                let newBonus: Int
                switch type {
                case .weapon:
                    newBonus = bestItem.attackBonus + bestItem.defenseBonus + bestItem.healthBonus
                case .armor:
                    newBonus = bestItem.defenseBonus + bestItem.healthBonus
                case .accessory:
                    newBonus = bestItem.attackBonus + bestItem.defenseBonus + bestItem.healthBonus
                }
                
                if newBonus > currentBonus {
                    switch type {
                    case .weapon:
                        player.weapon = bestItem
                    case .armor:
                        player.armor = bestItem
                    case .accessory:
                        player.accessory = bestItem
                    }
                    player.inventory.removeAll { $0.id == bestItem.id }
                    player.recalcStats()
                }
            }
        }
    }
    
    func getBestEquipment(for type: EquipmentType) -> Equipment? {
        let filtered = player.inventory.filter { $0.type == type }
        return filtered.max { $0.rarity.rawValue < $1.rarity.rawValue }
    }
    
    // MARK: - Auto Battle Toggle
    
    func toggleAutoBattle() {
        isAutoBattle.toggle()
    }
    
    var isAutoBattleEnabled: Bool {
        return isAutoBattle
    }
    
    func setBattleInterval(_ interval: TimeInterval) {
        battleInterval = max(0.2, interval)
    }
    
    var lastBattleTime: Date {
        return self.lastBattleTime
    }
    
    func shouldBattle(now: Date) -> Bool {
        return now.timeIntervalSince(lastBattleTime) >= battleInterval
    }
    
    func recordBattleTime() {
        lastBattleTime = Date()
    }
    
    // MARK: - Reset
    
    func resetPlayer() {
        player.health = player.maxHealth
        spawnMonster()
    }
}
