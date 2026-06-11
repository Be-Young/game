import Foundation

class GameStateManager {
    
    // MARK: - Singleton
    
    static let shared = GameStateManager()
    
    // MARK: - Properties
    
    private let defaults = UserDefaults.standard
    
    private enum Keys {
        static let playerHealth = "playerHealth"
        static let playerMaxHealth = "playerMaxHealth"
        static let playerAttack = "playerAttack"
        static let playerDefense = "playerDefense"
        static let playerCultivation = "playerCultivation"
        static let playerLevel = "playerLevel"
        static let playerRealm = "playerRealm"
        static let currentAreaIndex = "currentAreaIndex"
        static let lastSaveDate = "lastSaveDate"
    }
    
    // MARK: - Initialization
    
    private init() {}
    
    // MARK: - Save Methods
    
    func saveGameState() {
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        defaults.set(player.health, forKey: Keys.playerHealth)
        defaults.set(player.maxHealth, forKey: Keys.playerMaxHealth)
        defaults.set(player.attack, forKey: Keys.playerAttack)
        defaults.set(player.defense, forKey: Keys.playerDefense)
        defaults.set(player.cultivation, forKey: Keys.playerCultivation)
        defaults.set(player.level, forKey: Keys.playerLevel)
        defaults.set(player.realm, forKey: Keys.playerRealm)
        defaults.set(Date(), forKey: Keys.lastSaveDate)
        
        // Save current area
        let areaName = gameManager.getAreaName()
        let areaIndex = getAreaIndex(for: areaName)
        defaults.set(areaIndex, forKey: Keys.currentAreaIndex)
        
        print("Game state saved")
    }
    
    // MARK: - Load Methods
    
    func loadGameState() {
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        // Load player stats
        if let health = defaults.object(forKey: Keys.playerHealth) as? Int {
            player.health = health
        }
        if let maxHealth = defaults.object(forKey: Keys.playerMaxHealth) as? Int {
            player.maxHealth = maxHealth
        }
        if let attack = defaults.object(forKey: Keys.playerAttack) as? Int {
            player.attack = attack
        }
        if let defense = defaults.object(forKey: Keys.playerDefense) as? Int {
            player.defense = defense
        }
        if let cultivation = defaults.object(forKey: Keys.playerCultivation) as? Int {
            player.cultivation = cultivation
        }
        if let level = defaults.object(forKey: Keys.playerLevel) as? Int {
            player.level = level
        }
        if let realm = defaults.object(forKey: Keys.playerRealm) as? String {
            player.realm = realm
        }
        
        // Load area
        if let areaIndex = defaults.object(forKey: Keys.currentAreaIndex) as? Int {
            let area = getArea(for: areaIndex)
            // Note: Area switching would need GameManager integration
        }
        
        // Calculate offline cultivation
        if let lastSaveDate = defaults.object(forKey: Keys.lastSaveDate) as? Date {
            let offlineTime = Date().timeIntervalSince(lastSaveDate)
            let offlineSeconds = Int(offlineTime)
            guard offlineSeconds > 0 else { return }
            
            let offlineCultivation = offlineSeconds // 1 cultivation per second offline
            
            // Cap offline cultivation to 1 hour
            let cappedCultivation = min(offlineCultivation, 3600)
            player.cultivation += cappedCultivation
            
            // Apply level ups
            while true {
                let requiredCultivation = player.level * 100
                if player.cultivation >= requiredCultivation {
                    player.level += 1
                    player.cultivation -= player.level * 100
                } else {
                    break
                }
            }
            
            player.recalcStats()
            print("Offline cultivation: \(cappedCultivation) over \(offlineSeconds)s")
        }
        
        print("Game state loaded")
    }
    
    // MARK: - Helper Methods
    
    private func getAreaIndex(for areaName: String) -> Int {
        switch areaName {
        case "幽暗森林":
            return 0
        case "神秘洞府":
            return 1
        case "仙山秘境":
            return 2
        case "天界仙域":
            return 3
        default:
            return 0
        }
    }
    
    private func getArea(for index: Int) -> Area {
        switch index {
        case 0:
            return ForestArea()
        case 1:
            return CaveArea()
        case 2:
            return MountainArea()
        case 3:
            return HeavenArea()
        default:
            return ForestArea()
        }
    }
    
    // MARK: - Reset Methods
    
    func resetGameState() {
        let keys = ["playerHealth", "playerMaxHealth", "playerAttack", "playerDefense",
                     "playerCultivation", "playerLevel", "playerRealm", "currentAreaIndex", "lastSaveDate"]
        for key in keys {
            defaults.removeObject(forKey: key)
        }
        defaults.synchronize()
    }
}