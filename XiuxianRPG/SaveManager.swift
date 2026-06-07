import Foundation

class SaveManager {
    
    // MARK: - Singleton
    
    static let shared = SaveManager()
    
    // MARK: - Properties
    
    private let defaults = UserDefaults.standard
    private let fileManager = FileManager.default
    
    // MARK: - Initialization
    
    private init() {}
    
    // MARK: - Save Data Structure
    
    struct SaveData: Codable {
        let playerData: PlayerData
        let gameData: GameData
        let questData: QuestData
        let achievementData: AchievementData
        let settingsData: SettingsData
        let saveDate: Date
        let saveVersion: String
        
        struct PlayerData: Codable {
            let health: Int
            let maxHealth: Int
            let attack: Int
            let defense: Int
            let cultivation: Int
            let level: Int
            let realm: String
            let experience: Int
            let gold: Int
            let equipment: [EquipmentData]
            
            struct EquipmentData: Codable {
                let name: String
                let type: String
                let rarity: String
                let attackBonus: Int
                let defenseBonus: Int
                let healthBonus: Int
            }
        }
        
        struct GameData: Codable {
            let currentArea: String
            let monsterName: String
            let monsterLevel: Int
            let monsterHealth: Int
            let playTime: TimeInterval
            let lastPlayDate: Date
            
            enum CodingKeys: String, CodingKey {
                case currentArea, monsterName, monsterLevel, monsterHealth, playTime, lastPlayDate
            }
        }
        
        struct QuestData: Codable {
            let activeQuests: [Quest]
            let completedQuests: [Quest]
        }
        
        struct AchievementData: Codable {
            let unlockedAchievements: [Achievement]
        }
        
        struct SettingsData: Codable {
            let musicVolume: Float
            let soundVolume: Float
            let isMusicEnabled: Bool
            let isSoundEnabled: Bool
            let isVibrationEnabled: Bool
        }
    }
    
    // MARK: - Save Game
    
    func saveGame() -> Bool {
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        // Create player data
        let playerData = SaveData.PlayerData(
            health: player.health,
            maxHealth: player.maxHealth,
            attack: player.attack,
            defense: player.defense,
            cultivation: player.cultivation,
            level: player.level,
            realm: player.realm,
            experience: player.experience,
            gold: player.gold,
            equipment: []
        )
        
        // Create game data
        let gameData = SaveData.GameData(
            currentArea: gameManager.getAreaName(),
            monsterName: gameManager.getMonsterName(),
            monsterLevel: gameManager.getMonsterLevel(),
            monsterHealth: gameManager.getMonsterHealth(),
            playTime: getPlayTime(),
            lastPlayDate: Date()
        )
        
        // Create quest data
        let questData = SaveData.QuestData(
            activeQuests: QuestManager.shared.getActiveQuests(),
            completedQuests: QuestManager.shared.getCompletedQuests()
        )
        
        // Create achievement data
        let achievementData = SaveData.AchievementData(
            unlockedAchievements: AchievementManager.shared.getUnlockedAchievements()
        )
        
        // Create settings data
        let settingsData = SaveData.SettingsData(
            musicVolume: getMusicVolume(),
            soundVolume: getSoundVolume(),
            isMusicEnabled: isMusicEnabled(),
            isSoundEnabled: isSoundEnabled(),
            isVibrationEnabled: isVibrationEnabled()
        )
        
        // Create save data
        let saveData = SaveData(
            playerData: playerData,
            gameData: gameData,
            questData: questData,
            achievementData: achievementData,
            settingsData: settingsData,
            saveDate: Date(),
            saveVersion: "1.0"
        )
        
        // Encode and save
        do {
            let data = try JSONEncoder().encode(saveData)
            let success = saveToDefaults(data: data, key: "gameSave")
            
            if success {
                print("Game saved successfully")
                return true
            } else {
                print("Failed to save game to defaults")
                return false
            }
        } catch {
            print("Failed to encode save data: \(error)")
            return false
        }
    }
    
    // MARK: - Load Game
    
    func loadGame() -> Bool {
        guard let data = loadFromDefaults(key: "gameSave") else {
            print("No save data found")
            return false
        }
        
        do {
            let saveData = try JSONDecoder().decode(SaveData.self, from: data)
            
            // Apply save data
            applySaveData(saveData)
            
            print("Game loaded successfully")
            return true
        } catch {
            print("Failed to decode save data: \(error)")
            return false
        }
    }
    
    // MARK: - Apply Save Data
    
    private func applySaveData(_ saveData: SaveData) {
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        // Apply player data
        player.health = saveData.playerData.health
        player.maxHealth = saveData.playerData.maxHealth
        player.attack = saveData.playerData.attack
        player.defense = saveData.playerData.defense
        player.cultivation = saveData.playerData.cultivation
        player.level = saveData.playerData.level
        player.realm = saveData.playerData.realm
        player.experience = saveData.playerData.experience
        player.gold = saveData.playerData.gold
        
        // Apply game data
        // Note: We would need to update GameManager's currentArea
        // This is a simplified version
        
        // Apply quest data
        // Note: QuestManager would need to be updated to handle this
        
        // Apply achievement data
        // Note: AchievementManager would need to be updated to handle this
        
        // Apply settings data
        setMusicVolume(saveData.settingsData.musicVolume)
        setSoundVolume(saveData.settingsData.soundVolume)
        setMusicEnabled(saveData.settingsData.isMusicEnabled)
        setSoundEnabled(saveData.settingsData.isSoundEnabled)
        setVibrationEnabled(saveData.settingsData.isVibrationEnabled)
        
        // Update play time
        updatePlayTime(saveData.gameData.playTime)
    }
    
    // MARK: - Auto Save
    
    func enableAutoSave(interval: TimeInterval = 300) { // 5 minutes
        Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { _ in
            self.saveGame()
        }
    }
    
    // MARK: - Save Slots
    
    func saveToSlot(_ slot: Int) -> Bool {
        guard slot >= 0 && slot < 3 else {
            print("Invalid save slot: \(slot)")
            return false
        }
        
        let key = "gameSave_\(slot)"
        return saveToDefaults(data: getCurrentSaveData(), key: key)
    }
    
    func loadFromSlot(_ slot: Int) -> Bool {
        guard slot >= 0 && slot < 3 else {
            print("Invalid save slot: \(slot)")
            return false
        }
        
        let key = "gameSave_\(slot)"
        guard let data = loadFromDefaults(key: key) else {
            print("No save data in slot \(slot)")
            return false
        }
        
        do {
            let saveData = try JSONDecoder().decode(SaveData.self, from: data)
            applySaveData(saveData)
            print("Game loaded from slot \(slot)")
            return true
        } catch {
            print("Failed to decode save data from slot \(slot): \(error)")
            return false
        }
    }
    
    func deleteSlot(_ slot: Int) {
        guard slot >= 0 && slot < 3 else {
            return
        }
        
        let key = "gameSave_\(slot)"
        defaults.removeObject(forKey: key)
    }
    
    func getSlotInfo(_ slot: Int) -> (exists: Bool, date: Date?, level: Int)? {
        guard slot >= 0 && slot < 3 else {
            return nil
        }
        
        let key = "gameSave_\(slot)"
        guard let data = loadFromDefaults(key: key) else {
            return (false, nil, nil)
        }
        
        do {
            let saveData = try JSONDecoder().decode(SaveData.self, from: data)
            return (true, saveData.saveDate, saveData.playerData.level)
        } catch {
            return (false, nil, nil)
        }
    }
    
    // MARK: - Helper Methods
    
    private func getCurrentSaveData() -> Data? {
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        let playerData = SaveData.PlayerData(
            health: player.health,
            maxHealth: player.maxHealth,
            attack: player.attack,
            defense: player.defense,
            cultivation: player.cultivation,
            level: player.level,
            realm: player.realm,
            experience: player.experience,
            gold: player.gold,
            equipment: []
        )
        
        let gameData = SaveData.GameData(
            currentArea: gameManager.getAreaName(),
            monsterName: gameManager.getMonsterName(),
            monsterLevel: gameManager.getMonsterLevel(),
            monsterHealth: gameManager.getMonsterHealth(),
            playTime: getPlayTime(),
            lastPlayDate: Date()
        )
        
        let questData = SaveData.QuestData(
            activeQuests: QuestManager.shared.getActiveQuests(),
            completedQuests: QuestManager.shared.getCompletedQuests()
        )
        
        let achievementData = SaveData.AchievementData(
            unlockedAchievements: AchievementManager.shared.getUnlockedAchievements()
        )
        
        let settingsData = SaveData.SettingsData(
            musicVolume: getMusicVolume(),
            soundVolume: getSoundVolume(),
            isMusicEnabled: isMusicEnabled(),
            isSoundEnabled: isSoundEnabled(),
            isVibrationEnabled: isVibrationEnabled()
        )
        
        let saveData = SaveData(
            playerData: playerData,
            gameData: gameData,
            questData: questData,
            achievementData: achievementData,
            settingsData: settingsData,
            saveDate: Date(),
            saveVersion: "1.0"
        )
        
        return try? JSONEncoder().encode(saveData)
    }
    
    private func saveToDefaults(data: Data?, key: String) -> Bool {
        guard let data = data else {
            return false
        }
        
        defaults.set(data, forKey: key)
        return defaults.synchronize()
    }
    
    private func loadFromDefaults(key: String) -> Data? {
        return defaults.data(forKey: key)
    }
    
    // MARK: - Play Time Tracking
    
    private var playStartTime: Date?
    private var totalPlayTime: TimeInterval = 0
    
    func startPlayTimeTracking() {
        playStartTime = Date()
    }
    
    func stopPlayTimeTracking() {
        guard let startTime = playStartTime else { return }
        
        let sessionTime = Date().timeIntervalSince(startTime)
        totalPlayTime += sessionTime
        playStartTime = nil
    }
    
    func getPlayTime() -> TimeInterval {
        var currentTime = totalPlayTime
        
        if let startTime = playStartTime {
            currentTime += Date().timeIntervalSince(startTime)
        }
        
        return currentTime
    }
    
    private func updatePlayTime(_ time: TimeInterval) {
        totalPlayTime = time
    }
    
    // MARK: - Settings Helpers
    
    private func getMusicVolume() -> Float {
        return defaults.float(forKey: "musicVolume")
    }
    
    private func setMusicVolume(_ volume: Float) {
        defaults.set(volume, forKey: "musicVolume")
    }
    
    private func getSoundVolume() -> Float {
        return defaults.float(forKey: "soundVolume")
    }
    
    private func setSoundVolume(_ volume: Float) {
        defaults.set(volume, forKey: "soundVolume")
    }
    
    private func isMusicEnabled() -> Bool {
        return defaults.bool(forKey: "isMusicEnabled")
    }
    
    private func setMusicEnabled(_ enabled: Bool) {
        defaults.set(enabled, forKey: "isMusicEnabled")
    }
    
    private func isSoundEnabled() -> Bool {
        return defaults.bool(forKey: "isSoundEnabled")
    }
    
    private func setSoundEnabled(_ enabled: Bool) {
        defaults.set(enabled, forKey: "isSoundEnabled")
    }
    
    private func isVibrationEnabled() -> Bool {
        return defaults.bool(forKey: "isVibrationEnabled")
    }
    
    private func setVibrationEnabled(_ enabled: Bool) {
        defaults.set(enabled, forKey: "isVibrationEnabled")
    }
    
    // MARK: - Reset Game
    
    func resetGame() {
        // Clear all save data
        defaults.removeObject(forKey: "gameSave")
        
        // Clear save slots
        for i in 0..<3 {
            deleteSlot(i)
        }
        
        // Reset play time
        totalPlayTime = 0
        playStartTime = nil
        
        // Reset game state
        GameManager.shared.resetPlayer()
        
        print("Game reset complete")
    }
    
    // MARK: - Backup & Restore
    
    func backupSaveData() -> Data? {
        return getCurrentSaveData()
    }
    
    func restoreSaveData(_ data: Data) -> Bool {
        do {
            let saveData = try JSONDecoder().decode(SaveData.self, from: data)
            applySaveData(saveData)
            return true
        } catch {
            print("Failed to restore save data: \(error)")
            return false
        }
    }
    
    // MARK: - Export/Import
    
    func exportSaveData() -> String? {
        guard let data = getCurrentSaveData() else {
            return nil
        }
        
        return data.base64EncodedString()
    }
    
    func importSaveData(_ base64String: String) -> Bool {
        guard let data = Data(base64Encoded: base64String) else {
            print("Invalid base64 string")
            return false
        }
        
        return restoreSaveData(data)
    }
}