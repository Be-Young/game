import Foundation

class TestRunner {
    
    // MARK: - Singleton
    
    static let shared = TestRunner()
    
    // MARK: - Properties
    
    private var testResults: [String: Bool] = [:]
    
    // MARK: - Initialization
    
    private init() {}
    
    // MARK: - Test Execution
    
    func runAllTests() {
        print("Starting comprehensive game tests...")
        
        // Run unit tests
        runUnitTests()
        
        // Run integration tests
        runIntegrationTests()
        
        // Run performance tests
        runPerformanceTests()
        
        // Print results
        printTestResults()
    }
    
    // MARK: - Unit Tests
    
    private func runUnitTests() {
        print("\n=== Running Unit Tests ===")
        
        // Test Player class
        testPlayerClass()
        
        // Test Monster class
        testMonsterClass()
        
        // Test Area classes
        testAreaClasses()
        
        // Test Equipment class
        testEquipmentClass()
    }
    
    private func testPlayerClass() {
        print("Testing Player class...")
        
        let player = Player()
        
        // Test initial values
        assert(player.health == 100, "Initial health should be 100")
        assert(player.maxHealth == 100, "Initial max health should be 100")
        assert(player.attack == 10, "Initial attack should be 10")
        assert(player.defense == 5, "Initial defense should be 5")
        assert(player.cultivation == 0, "Initial cultivation should be 0")
        assert(player.level == 1, "Initial level should be 1")
        assert(player.realm == "炼气", "Initial realm should be 炼气")
        
        // Test equipment
        let weapon = Equipment(name: "木剑", type: .weapon, attackBonus: 5)
        player.equip(weapon)
        assert(player.attack == 15, "Attack should be 15 after equipping weapon")
        
        testResults["PlayerClass"] = true
        print("Player class tests passed!")
    }
    
    private func testMonsterClass() {
        print("Testing Monster class...")
        
        let monster = Monster(name: "野狼", health: 50, attack: 8, defense: 3, level: 1, experience: 10)
        
        // Test initial values
        assert(monster.name == "野狼", "Monster name should be 野狼")
        assert(monster.health == 50, "Monster health should be 50")
        assert(monster.maxHealth == 50, "Monster max health should be 50")
        assert(monster.attack == 8, "Monster attack should be 8")
        assert(monster.defense == 3, "Monster defense should be 3")
        assert(monster.level == 1, "Monster level should be 1")
        assert(monster.experience == 10, "Monster experience should be 10")
        
        // Test damage
        monster.health -= 20
        assert(monster.health == 30, "Monster health should be 30 after taking 20 damage")
        
        testResults["MonsterClass"] = true
        print("Monster class tests passed!")
    }
    
    private func testAreaClasses() {
        print("Testing Area classes...")
        
        // Test ForestArea
        let forest = ForestArea()
        assert(forest.name == "幽暗森林", "Forest name should be 幽暗森林")
        assert(forest.baseLevel == 1, "Forest base level should be 1")
        
        // Test CaveArea
        let cave = CaveArea()
        assert(cave.name == "神秘洞府", "Cave name should be 神秘洞府")
        assert(cave.baseLevel == 10, "Cave base level should be 10")
        
        // Test MountainArea
        let mountain = MountainArea()
        assert(mountain.name == "仙山秘境", "Mountain name should be 仙山秘境")
        assert(mountain.baseLevel == 20, "Mountain base level should be 20")
        
        // Test HeavenArea
        let heaven = HeavenArea()
        assert(heaven.name == "天界仙域", "Heaven name should be 天界仙域")
        assert(heaven.baseLevel == 30, "Heaven base level should be 30")
        
        // Test area progression
        let nextArea = forest.nextArea()
        assert(nextArea.name == "神秘洞府", "Next area after forest should be 神秘洞府")
        
        testResults["AreaClasses"] = true
        print("Area class tests passed!")
    }
    
    private func testEquipmentClass() {
        print("Testing Equipment class...")
        
        // Test weapon
        let weapon = Equipment(name: "木剑", type: .weapon, attackBonus: 5)
        assert(weapon.name == "木剑", "Weapon name should be 木剑")
        assert(weapon.type == .weapon, "Weapon type should be .weapon")
        assert(weapon.attackBonus == 5, "Weapon attack bonus should be 5")
        assert(weapon.defenseBonus == 0, "Weapon defense bonus should be 0")
        assert(weapon.healthBonus == 0, "Weapon health bonus should be 0")
        
        // Test armor
        let armor = Equipment(name: "布衣", type: .armor, defenseBonus: 3)
        assert(armor.name == "布衣", "Armor name should be 布衣")
        assert(armor.type == .armor, "Armor type should be .armor")
        assert(armor.defenseBonus == 3, "Armor defense bonus should be 3")
        
        // Test accessory
        let accessory = Equipment(name: "玉佩", type: .accessory, healthBonus: 20)
        assert(accessory.name == "玉佩", "Accessory name should be 玉佩")
        assert(accessory.type == .accessory, "Accessory type should be .accessory")
        assert(accessory.healthBonus == 20, "Accessory health bonus should be 20")
        
        testResults["EquipmentClass"] = true
        print("Equipment class tests passed!")
    }
    
    // MARK: - Integration Tests
    
    private func runIntegrationTests() {
        print("\n=== Running Integration Tests ===")
        
        // Test GameManager integration
        testGameManagerIntegration()
        
        // Test battle system integration
        testBattleSystemIntegration()
        
        // Test cultivation system integration
        testCultivationSystemIntegration()
    }
    
    private func testGameManagerIntegration() {
        print("Testing GameManager integration...")
        
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        // Reset game state for testing
        player.health = 100
        player.maxHealth = 100
        player.attack = 10
        player.defense = 5
        player.cultivation = 0
        player.level = 1
        player.realm = "炼气"
        
        // Test initial state
        assert(gameManager.getPlayerHealth() == 100, "GameManager player health should be 100")
        assert(gameManager.getPlayerLevel() == 1, "GameManager player level should be 1")
        assert(gameManager.getPlayerRealm() == "炼气", "GameManager player realm should be 炼气")
        
        // Test monster spawning
        gameManager.spawnMonster()
        let monster = gameManager.getCurrentMonster()
        assert(monster != nil, "Monster should be spawned")
        
        testResults["GameManagerIntegration"] = true
        print("GameManager integration tests passed!")
    }
    
    private func testBattleSystemIntegration() {
        print("Testing battle system integration...")
        
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        // Reset player for testing
        player.health = 100
        player.attack = 10
        player.defense = 5
        
        // Spawn a monster
        gameManager.spawnMonster()
        
        // Test attack sequence
        let playerDamage = gameManager.playerAttack()
        assert(playerDamage >= 0, "Player damage should be non-negative")
        
        let monsterDamage = gameManager.monsterAttack()
        assert(monsterDamage >= 0, "Monster damage should be non-negative")
        
        // Test battle outcome
        if gameManager.isMonsterDefeated() {
            // Monster was defeated
            gameManager.defeatMonster()
            assert(gameManager.getCurrentMonster() != nil, "New monster should spawn after defeat")
        }
        
        testResults["BattleSystemIntegration"] = true
        print("Battle system integration tests passed!")
    }
    
    private func testCultivationSystemIntegration() {
        print("Testing cultivation system integration...")
        
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        // Reset player for testing
        player.cultivation = 0
        player.level = 1
        
        // Test cultivation
        for _ in 0..<100 {
            gameManager.cultivate()
        }
        
        // Should trigger level up
        assert(player.level == 2, "Player should level up after 100 cultivation points")
        assert(player.cultivation == 0, "Cultivation should reset after level up")
        
        testResults["CultivationSystemIntegration"] = true
        print("Cultivation system integration tests passed!")
    }
    
    // MARK: - Performance Tests
    
    private func runPerformanceTests() {
        print("\n=== Running Performance Tests ===")
        
        // Test cultivation performance
        testCultivationPerformance()
        
        // Test battle performance
        testBattlePerformance()
        
        // Test area spawning performance
        testAreaSpawningPerformance()
    }
    
    private func testCultivationPerformance() {
        print("Testing cultivation performance...")
        
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        // Reset player
        player.cultivation = 0
        player.level = 1
        
        let startTime = Date()
        
        // Perform 1000 cultivations
        for _ in 0..<1000 {
            gameManager.cultivate()
        }
        
        let endTime = Date()
        let duration = endTime.timeIntervalSince(startTime)
        
        print("1000 cultivations completed in \(duration) seconds")
        
        testResults["CultivationPerformance"] = true
        print("Cultivation performance test passed!")
    }
    
    private func testBattlePerformance() {
        print("Testing battle performance...")
        
        let gameManager = GameManager.shared
        let player = gameManager.getPlayer()
        
        // Reset player
        player.health = 1000
        player.attack = 100
        player.defense = 50
        
        let startTime = Date()
        
        // Perform 100 battle rounds
        for _ in 0..<100 {
            gameManager.spawnMonster()
            
            while !gameManager.isMonsterDefeated() && !gameManager.isPlayerDefeated() {
                _ = gameManager.playerAttack()
                if !gameManager.isMonsterDefeated() {
                    _ = gameManager.monsterAttack()
                }
            }
            
            if gameManager.isMonsterDefeated() {
                gameManager.defeatMonster()
            }
        }
        
        let endTime = Date()
        let duration = endTime.timeIntervalSince(startTime)
        
        print("100 battle rounds completed in \(duration) seconds")
        
        testResults["BattlePerformance"] = true
        print("Battle performance test passed!")
    }
    
    private func testAreaSpawningPerformance() {
        print("Testing area spawning performance...")
        
        let gameManager = GameManager.shared
        
        let startTime = Date()
        
        // Spawn 1000 monsters
        for _ in 0..<1000 {
            gameManager.spawnMonster()
        }
        
        let endTime = Date()
        let duration = endTime.timeIntervalSince(startTime)
        
        print("1000 monster spawns completed in \(duration) seconds")
        
        testResults["AreaSpawningPerformance"] = true
        print("Area spawning performance test passed!")
    }
    
    // MARK: - Results
    
    private func printTestResults() {
        print("\n=== Test Results ===")
        
        var passedTests = 0
        var failedTests = 0
        
        for (testName, passed) in testResults {
            if passed {
                print("✓ \(testName): PASSED")
                passedTests += 1
            } else {
                print("✗ \(testName): FAILED")
                failedTests += 1
            }
        }
        
        print("\nSummary:")
        print("Total tests: \(testResults.count)")
        print("Passed: \(passedTests)")
        print("Failed: \(failedTests)")
        
        if failedTests == 0 {
            print("\n🎉 All tests passed!")
        } else {
            print("\n❌ Some tests failed!")
        }
    }
}