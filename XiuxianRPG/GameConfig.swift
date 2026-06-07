import Foundation

class GameConfig {
    
    // MARK: - Singleton
    
    static let shared = GameConfig()
    
    // MARK: - Game Settings
    
    struct GameSettings {
        static let maxLevel = 100
        static let baseHealth = 100
        static let healthPerLevel = 20
        static let baseAttack = 10
        static let attackPerLevel = 5
        static let baseDefense = 5
        static let defensePerLevel = 3
        static let cultivationPerSecond = 1
        static let cultivationPerLevel = 100
    }
    
    // MARK: - Realm Configuration
    
    struct RealmConfig {
        let name: String
        let levelRange: ClosedRange<Int>
        let healthMultiplier: Double
        let attackMultiplier: Double
        let defenseMultiplier: Double
        let cultivationMultiplier: Double
        
        static let realms = [
            RealmConfig(name: "炼气", levelRange: 1...10, healthMultiplier: 1.0, attackMultiplier: 1.0, defenseMultiplier: 1.0, cultivationMultiplier: 1.0),
            RealmConfig(name: "筑基", levelRange: 11...20, healthMultiplier: 1.2, attackMultiplier: 1.2, defenseMultiplier: 1.2, cultivationMultiplier: 1.5),
            RealmConfig(name: "金丹", levelRange: 21...30, healthMultiplier: 1.5, attackMultiplier: 1.5, defenseMultiplier: 1.5, cultivationMultiplier: 2.0),
            RealmConfig(name: "元婴", levelRange: 31...40, healthMultiplier: 1.8, attackMultiplier: 1.8, defenseMultiplier: 1.8, cultivationMultiplier: 2.5),
            RealmConfig(name: "化神", levelRange: 41...50, healthMultiplier: 2.0, attackMultiplier: 2.0, defenseMultiplier: 2.0, cultivationMultiplier: 3.0),
            RealmConfig(name: "合体", levelRange: 51...60, healthMultiplier: 2.5, attackMultiplier: 2.5, defenseMultiplier: 2.5, cultivationMultiplier: 4.0),
            RealmConfig(name: "大乘", levelRange: 61...70, healthMultiplier: 3.0, attackMultiplier: 3.0, defenseMultiplier: 3.0, cultivationMultiplier: 5.0),
            RealmConfig(name: "渡劫", levelRange: 71...100, healthMultiplier: 4.0, attackMultiplier: 4.0, defenseMultiplier: 4.0, cultivationMultiplier: 10.0)
        ]
        
        static func getRealm(for level: Int) -> RealmConfig {
            return realms.first { $0.levelRange.contains(level) } ?? realms[0]
        }
    }
    
    // MARK: - Monster Configuration
    
    struct MonsterConfig {
        let name: String
        let baseHealth: Int
        let baseAttack: Int
        let baseDefense: Int
        let baseExperience: Int
        let levelRange: ClosedRange<Int>
        
        static let monsters = [
            // Forest monsters
            MonsterConfig(name: "野狼", baseHealth: 50, baseAttack: 8, baseDefense: 3, baseExperience: 10, levelRange: 1...10),
            MonsterConfig(name: "毒蛇", baseHealth: 40, baseAttack: 12, baseDefense: 2, baseExperience: 12, levelRange: 1...10),
            MonsterConfig(name: "黑熊", baseHealth: 80, baseAttack: 15, baseDefense: 5, baseExperience: 15, levelRange: 5...15),
            MonsterConfig(name: "树妖", baseHealth: 100, baseAttack: 18, baseDefense: 8, baseExperience: 20, levelRange: 10...20),
            
            // Cave monsters
            MonsterConfig(name: "蝙蝠", baseHealth: 60, baseAttack: 20, baseDefense: 5, baseExperience: 25, levelRange: 15...25),
            MonsterConfig(name: "石巨人", baseHealth: 150, baseAttack: 25, baseDefense: 15, baseExperience: 30, levelRange: 20...30),
            MonsterConfig(name: "洞穴蜘蛛", baseHealth: 90, baseAttack: 30, baseDefense: 10, baseExperience: 35, levelRange: 25...35),
            MonsterConfig(name: "幽灵", baseHealth: 120, baseAttack: 35, baseDefense: 12, baseExperience: 40, levelRange: 30...40),
            
            // Mountain monsters
            MonsterConfig(name: "仙鹤", baseHealth: 200, baseAttack: 40, baseDefense: 20, baseExperience: 50, levelRange: 35...45),
            MonsterConfig(name: "灵狐", baseHealth: 180, baseAttack: 45, baseDefense: 18, baseExperience: 55, levelRange: 40...50),
            MonsterConfig(name: "山神", baseHealth: 300, baseAttack: 50, baseDefense: 25, baseExperience: 60, levelRange: 45...55),
            MonsterConfig(name: "凤凰", baseHealth: 400, baseAttack: 60, baseDefense: 30, baseExperience: 70, levelRange: 50...60),
            
            // Heaven monsters
            MonsterConfig(name: "天兵", baseHealth: 500, baseAttack: 70, baseDefense: 35, baseExperience: 80, levelRange: 55...65),
            MonsterConfig(name: "仙将", baseHealth: 600, baseAttack: 80, baseDefense: 40, baseExperience: 90, levelRange: 60...70),
            MonsterConfig(name: "神兽", baseHealth: 800, baseAttack: 100, baseDefense: 50, baseExperience: 100, levelRange: 65...80),
            MonsterConfig(name: "龙王", baseHealth: 1000, baseAttack: 120, baseDefense: 60, baseExperience: 150, levelRange: 75...100)
        ]
        
        static func getMonster(for level: Int) -> MonsterConfig {
            let availableMonsters = monsters.filter { $0.levelRange.contains(level) }
            return availableMonsters.randomElement() ?? monsters[0]
        }
    }
    
    // MARK: - Area Configuration
    
    struct AreaConfig {
        let name: String
        let description: String
        let baseLevel: Int
        let maxLevel: Int
        let monsterTypes: [String]
        let unlockLevel: Int
        
        static let areas = [
            AreaConfig(name: "幽暗森林", description: "新手修炼之地，灵气稀薄但安全", baseLevel: 1, maxLevel: 20, monsterTypes: ["野狼", "毒蛇", "黑熊", "树妖"], unlockLevel: 1),
            AreaConfig(name: "神秘洞府", description: "古老修士的洞府，蕴含丰富灵气", baseLevel: 15, maxLevel: 35, monsterTypes: ["蝙蝠", "石巨人", "洞穴蜘蛛", "幽灵"], unlockLevel: 15),
            AreaConfig(name: "仙山秘境", description: "仙人修炼的圣地，灵气浓郁", baseLevel: 30, maxLevel: 50, monsterTypes: ["仙鹤", "灵狐", "山神", "凤凰"], unlockLevel: 30),
            AreaConfig(name: "天界仙域", description: "仙界入口，充满强大敌人", baseLevel: 50, maxLevel: 100, monsterTypes: ["天兵", "仙将", "神兽", "龙王"], unlockLevel: 50)
        ]
        
        static func getArea(for level: Int) -> AreaConfig {
            return areas.first { $0.unlockLevel <= level } ?? areas[0]
        }
        
        static func getNextArea(after currentArea: AreaConfig) -> AreaConfig? {
            guard let currentIndex = areas.firstIndex(where: { $0.name == currentArea.name }) else {
                return nil
            }
            
            let nextIndex = areas.index(after: currentIndex)
            return nextIndex < areas.count ? areas[nextIndex] : nil
        }
    }
    
    // MARK: - Equipment Configuration
    
    struct EquipmentConfig {
        let name: String
        let type: EquipmentType
        let rarity: EquipmentRarity
        let levelRequirement: Int
        let attackBonus: Int
        let defenseBonus: Int
        let healthBonus: Int
        let description: String
        
        enum EquipmentType: String {
            case weapon = "武器"
            case armor = "防具"
            case accessory = "饰品"
        }
        
        enum EquipmentRarity: String {
            case common = "凡品"
            case uncommon = "灵品"
            case rare = "宝品"
            case epic = "仙品"
            case legendary = "神品"
            
            var color: UIColor {
                switch self {
                case .common: return .white
                case .uncommon: return .green
                case .rare: return .blue
                case .epic: return .purple
                case .legendary: return .orange
                }
            }
        }
        
        static let weapons = [
            EquipmentConfig(name: "木剑", type: .weapon, rarity: .common, levelRequirement: 1, attackBonus: 5, defenseBonus: 0, healthBonus: 0, description: "新手使用的木剑"),
            EquipmentConfig(name: "铁剑", type: .weapon, rarity: .common, levelRequirement: 5, attackBonus: 10, defenseBonus: 0, healthBonus: 0, description: "普通铁剑"),
            EquipmentConfig(name: "青锋剑", type: .weapon, rarity: .uncommon, levelRequirement: 10, attackBonus: 20, defenseBonus: 0, healthBonus: 0, description: "锋利的青锋剑"),
            EquipmentConfig(name: "玄铁剑", type: .weapon, rarity: .rare, levelRequirement: 20, attackBonus: 40, defenseBonus: 0, healthBonus: 0, description: "玄铁打造的宝剑"),
            EquipmentConfig(name: "仙剑", type: .weapon, rarity: .epic, levelRequirement: 30, attackBonus: 80, defenseBonus: 0, healthBonus: 0, description: "仙人使用的飞剑"),
            EquipmentConfig(name: "轩辕剑", type: .weapon, rarity: .legendary, levelRequirement: 50, attackBonus: 200, defenseBonus: 0, healthBonus: 0, description: "上古神剑")
        ]
        
        static let armors = [
            EquipmentConfig(name: "布衣", type: .armor, rarity: .common, levelRequirement: 1, attackBonus: 0, defenseBonus: 3, healthBonus: 0, description: "普通布衣"),
            EquipmentConfig(name: "皮甲", type: .armor, rarity: .common, levelRequirement: 5, attackBonus: 0, defenseBonus: 8, healthBonus: 0, description: "皮革制成的盔甲"),
            EquipmentConfig(name: "锁子甲", type: .armor, rarity: .uncommon, levelRequirement: 10, attackBonus: 0, defenseBonus: 15, healthBonus: 0, description: "锁子甲"),
            EquipmentConfig(name: "玄铁甲", type: .armor, rarity: .rare, levelRequirement: 20, attackBonus: 0, defenseBonus: 30, healthBonus: 0, description: "玄铁打造的盔甲"),
            EquipmentConfig(name: "仙甲", type: .armor, rarity: .epic, levelRequirement: 30, attackBonus: 0, defenseBonus: 60, healthBonus: 0, description: "仙人穿戴的盔甲"),
            EquipmentConfig(name: "轩辕甲", type: .armor, rarity: .legendary, levelRequirement: 50, attackBonus: 0, defenseBonus: 150, healthBonus: 0, description: "上古神甲")
        ]
        
        static let accessories = [
            EquipmentConfig(name: "玉佩", type: .accessory, rarity: .common, levelRequirement: 1, attackBonus: 0, defenseBonus: 0, healthBonus: 20, description: "普通玉佩"),
            EquipmentConfig(name: "护身符", type: .accessory, rarity: .common, levelRequirement: 5, attackBonus: 0, defenseBonus: 0, healthBonus: 50, description: "护身符"),
            EquipmentConfig(name: "灵珠", type: .accessory, rarity: .uncommon, levelRequirement: 10, attackBonus: 5, defenseBonus: 5, healthBonus: 100, description: "蕴含灵力的珠子"),
            EquipmentConfig(name: "仙玉", type: .accessory, rarity: .rare, levelRequirement: 20, attackBonus: 10, defenseBonus: 10, healthBonus: 200, description: "仙界玉石"),
            EquipmentConfig(name: "神器碎片", type: .accessory, rarity: .epic, levelRequirement: 30, attackBonus: 20, defenseBonus: 20, healthBonus: 500, description: "神器碎片"),
            EquipmentConfig(name: "轩辕镜", type: .accessory, rarity: .legendary, levelRequirement: 50, attackBonus: 50, defenseBonus: 50, healthBonus: 1000, description: "上古神器")
        ]
        
        static func getRandomEquipment(level: Int) -> EquipmentConfig {
            let allEquipment = weapons + armors + accessories
            let availableEquipment = allEquipment.filter { $0.levelRequirement <= level }
            
            // Weight by rarity
            let weightedEquipment = availableEquipment.compactMap { equipment -> EquipmentConfig? in
                let weight: Int
                switch equipment.rarity {
                case .common: weight = 50
                case .uncommon: weight = 30
                case .rare: weight = 15
                case .epic: weight = 4
                case .legendary: weight = 1
                }
                
                return Int.random(in: 0..<100) < weight ? equipment : nil
            }
            
            return weightedEquipment.randomElement() ?? availableEquipment[0]
        }
    }
    
    // MARK: - Initialization
    
    private init() {}
    
    // MARK: - Game Balance
    
    func calculateDamage(attackerAttack: Int, defenderDefense: Int) -> Int {
        let baseDamage = attackerAttack - defenderDefense
        let randomFactor = Double.random(in: 0.8...1.2)
        let finalDamage = Double(baseDamage) * randomFactor
        return max(1, Int(finalDamage))
    }
    
    func calculateExperience(level: Int, monsterLevel: Int) -> Int {
        let baseExperience = level * 10
        let levelDifference = monsterLevel - level
        let multiplier = 1.0 + Double(levelDifference) * 0.1
        let finalExperience = Double(baseExperience) * multiplier
        return max(1, Int(finalExperience))
    }
    
    func calculateCultivationPerSecond(level: Int, realm: RealmConfig) -> Int {
        let baseCultivation = GameSettings.cultivationPerSecond
        let levelBonus = level / 10
        let realmBonus = Int(realm.cultivationMultiplier)
        return baseCultivation + levelBonus * realmBonus
    }
    
    // MARK: - Save/Load Configuration
    
    func saveConfiguration() {
        // Save configuration to UserDefaults
        let defaults = UserDefaults.standard
        
        // Save game settings
        defaults.set(GameSettings.maxLevel, forKey: "maxLevel")
        defaults.set(GameSettings.baseHealth, forKey: "baseHealth")
        defaults.set(GameSettings.cultivationPerSecond, forKey: "cultivationPerSecond")
        
        print("Configuration saved")
    }
    
    func loadConfiguration() {
        // Load configuration from UserDefaults
        let defaults = UserDefaults.standard
        
        // Load game settings
        // Note: In a real app, you would load these values
        // For now, we use the static defaults
        
        print("Configuration loaded")
    }
}