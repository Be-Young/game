import Foundation

class GameManagerTests {
    
    // MARK: - Test Cases
    
    static func runAllTests() {
        print("Running GameManager tests...")
        
        testPlayerInitialization()
        testMonsterInitialization()
        testBattleSystem()
        testCultivationSystem()
        testLevelUpSystem()
        testAreaSystem()
        
        print("All tests completed!")
    }
    
    // MARK: - Test Methods
    
    static func testPlayerInitialization() {
        print("Testing player initialization...")
        
        let player = Player()
        
        assert(player.health == 100, "Player health should be 100")
        assert(player.maxHealth == 100, "Player max health should be 100")
        assert(player.attack == 10, "Player attack should be 10")
        assert(player.defense == 5, "Player defense should be 5")
        assert(player.cultivation == 0, "Player cultivation should be 0")
        assert(player.level == 1, "Player level should be 1")
        assert(player.realm == "炼气", "Player realm should be 炼气")
        
        print("Player initialization tests passed!")
    }
    
    static func testMonsterInitialization() {
        print("Testing monster initialization...")
        
        let monster = Monster(name: "野狼", health: 50, attack: 8, defense: 3, level: 1, experience: 10)
        
        assert(monster.name == "野狼", "Monster name should be 野狼")
        assert(monster.health == 50, "Monster health should be 50")
        assert(monster.maxHealth == 50, "Monster max health should be 50")
        assert(monster.attack == 8, "Monster attack should be 8")
        assert(monster.defense == 3, "Monster defense should be 3")
        assert(monster.level == 1, "Monster level should be 1")
        assert(monster.experience == 10, "Monster experience should be 10")
        
        print("Monster initialization tests passed!")
    }
    
    static func testBattleSystem() {
        print("Testing battle system...")
        
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        // Reset player for testing
        player.health = 100
        player.attack = 10
        player.defense = 5
        
        // Spawn a test monster
        gameManager.spawnMonster()
        
        // Test player attack
        let playerDamage = gameManager.playerAttack()
        assert(playerDamage >= 0, "Player damage should be non-negative")
        
        // Test monster attack
        let monsterDamage = gameManager.monsterAttack()
        assert(monsterDamage >= 0, "Monster damage should be non-negative")
        
        // Test if monster is defeated
        let isMonsterDefeated = gameManager.isMonsterDefeated()
        // This depends on the monster's health and damage dealt
        
        // Test if player is defeated
        let isPlayerDefeated = gameManager.isPlayerDefeated()
        // This depends on the player's health and damage taken
        
        print("Battle system tests passed!")
    }
    
    static func testCultivationSystem() {
        print("Testing cultivation system...")
        
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        // Reset player for testing
        player.cultivation = 0
        player.level = 1
        
        // Test cultivation
        gameManager.cultivate()
        assert(player.cultivation == 1, "Cultivation should be 1 after one cultivation")
        
        // Test multiple cultivations
        for _ in 0..<99 {
            gameManager.cultivate()
        }
        assert(player.cultivation == 100, "Cultivation should be 100 after 100 cultivations")
        
        print("Cultivation system tests passed!")
    }
    
    static func testLevelUpSystem() {
        print("Testing level up system...")
        
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        // Reset player for testing
        player.level = 1
        player.cultivation = 0
        player.health = 100
        player.maxHealth = 100
        player.attack = 10
        player.defense = 5
        
        // Set cultivation to trigger level up
        player.cultivation = 100
        
        // Trigger level up
        gameManager.levelUp()
        
        assert(player.level == 2, "Player level should be 2 after level up")
        assert(player.cultivation == 0, "Cultivation should be reset to 0 after level up")
        assert(player.maxHealth == 120, "Max health should increase by 20")
        assert(player.health == 120, "Health should be restored to max health")
        assert(player.attack == 15, "Attack should increase by 5")
        assert(player.defense == 8, "Defense should increase by 3")
        
        print("Level up system tests passed!")
    }
    
    static func testAreaSystem() {
        print("Testing area system...")
        
        let gameManager = GameManager.shared
        
        // Test initial area
        assert(gameManager.getAreaName() == "幽暗森林", "Initial area should be 幽暗森林")
        
        // Test moving to next area
        gameManager.moveToNextArea()
        assert(gameManager.getAreaName() == "神秘洞府", "Second area should be 神秘洞府")
        
        // Test moving to third area
        gameManager.moveToNextArea()
        assert(gameManager.getAreaName() == "仙山秘境", "Third area should be 仙山秘境")
        
        // Test moving to fourth area
        gameManager.moveToNextArea()
        assert(gameManager.getAreaName() == "天界仙域", "Fourth area should be 天界仙域")
        
        print("Area system tests passed!")
    }
}

// MARK: - Main Test Runner

class TestRunner {
    
    static func runTests() {
        print("Starting game tests...")
        
        // Run GameManager tests
        GameManagerTests.runAllTests()
        
        // Run additional tests
        testGameStateManager()
        testPixelArtGenerator()
        
        print("All tests completed successfully!")
    }
    
    private static func testGameStateManager() {
        print("Testing GameStateManager...")
        
        let gameStateManager = GameStateManager.shared
        
        // Test save and load
        gameStateManager.saveGameState()
        gameStateManager.loadGameState()
        
        print("GameStateManager tests passed!")
    }
    
    private static func testPixelArtGenerator() {
        print("Testing PixelArtGenerator...")
        
        // Test player sprite creation
        let playerSprite = PixelArtGenerator.createPlayerSprite()
        assert(playerSprite.size.width == 32, "Player sprite width should be 32")
        assert(playerSprite.size.height == 32, "Player sprite height should be 32")
        
        // Test monster sprite creation
        let monsterSprite = PixelArtGenerator.createMonsterSprite(type: "野狼")
        assert(monsterSprite.size.width == 32, "Monster sprite width should be 32")
        assert(monsterSprite.size.height == 32, "Monster sprite height should be 32")
        
        print("PixelArtGenerator tests passed!")
    }
}