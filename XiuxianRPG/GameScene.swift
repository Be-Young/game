import SpriteKit
import GameplayKit

class GameScene: SKScene {
    
    // MARK: - Properties
    
    private var player: SKSpriteNode?
    private var playerLabel: SKLabelNode?
    private var playerHealthLabel: SKLabelNode?
    private var cultivationLabel: SKLabelNode?
    private var realmLabel: SKLabelNode?
    private var monster: SKSpriteNode?
    private var monsterLabel: SKLabelNode?
    private var monsterHealthLabel: SKLabelNode?
    private var areaLabel: SKLabelNode?
    
    private var cultivationTimer: Timer?
    private var battleTimer: Timer?
    private var isBattling: Bool = false
    
    private let gameManager = GameManager.shared
    
    // MARK: - Scene Lifecycle
    
    override func didMove(to view: SKView) {
        // Load game state
        GameStateManager.shared.loadGameState()
        
        setupScene()
        startCultivation()
        updateUI()
    }
    
    override func willMove(from view: SKView) {
        // Save game state when leaving the scene
        cultivationTimer?.invalidate()
        battleTimer?.invalidate()
        GameStateManager.shared.saveGameState()
    }
    
    // MARK: - Setup
    
    private func setupScene() {
        // Set up background based on current area
        let backgroundTexture = PixelArtGenerator.createBackgroundTexture(for: gameManager.getAreaName())
        let background = SKSpriteNode(texture: backgroundTexture)
        background.position = CGPoint(x: size.width * 0.5, y: size.height * 0.5)
        background.size = size
        background.zPosition = -1
        addChild(background)
        
        setupPlayer()
        setupMonster()
        setupUI()
        setupBattleArea()
    }
    
    private func setupPlayer() {
        // Create player sprite using pixel art generator
        player = PixelArtGenerator.createPlayerSprite()
        player?.position = CGPoint(x: size.width * 0.3, y: size.height * 0.5)
        player?.name = "player"
        
        if let player = player {
            addChild(player)
        }
        
        // Player label
        playerLabel = SKLabelNode(fontNamed: "Courier")
        playerLabel?.text = "修仙者 Lv.\(gameManager.getPlayerLevel())"
        playerLabel?.fontSize = 16
        playerLabel?.fontColor = .white
        playerLabel?.position = CGPoint(x: size.width * 0.3, y: size.height * 0.5 - 40)
        
        if let playerLabel = playerLabel {
            addChild(playerLabel)
        }
        
        // Player health label
        playerHealthLabel = SKLabelNode(fontNamed: "Courier")
        playerHealthLabel?.text = "HP: \(gameManager.getPlayerHealth())/\(gameManager.getPlayerMaxHealth())"
        playerHealthLabel?.fontSize = 14
        playerHealthLabel?.fontColor = .green
        playerHealthLabel?.position = CGPoint(x: size.width * 0.3, y: size.height * 0.5 - 60)
        
        if let playerHealthLabel = playerHealthLabel {
            addChild(playerHealthLabel)
        }
    }
    
    private func setupMonster() {
        // Create monster sprite using pixel art generator
        monster = PixelArtGenerator.createMonsterSprite(type: gameManager.getMonsterName())
        monster?.position = CGPoint(x: size.width * 0.7, y: size.height * 0.5)
        monster?.name = "monster"
        
        if let monster = monster {
            addChild(monster)
        }
        
        // Monster label
        monsterLabel = SKLabelNode(fontNamed: "Courier")
        monsterLabel?.text = "\(gameManager.getMonsterName()) Lv.\(gameManager.getMonsterLevel())"
        monsterLabel?.fontSize = 16
        monsterLabel?.fontColor = .red
        monsterLabel?.position = CGPoint(x: size.width * 0.7, y: size.height * 0.5 - 40)
        
        if let monsterLabel = monsterLabel {
            addChild(monsterLabel)
        }
        
        // Monster health label
        monsterHealthLabel = SKLabelNode(fontNamed: "Courier")
        monsterHealthLabel?.text = "HP: \(gameManager.getMonsterHealth())/\(gameManager.getMonsterMaxHealth())"
        monsterHealthLabel?.fontSize = 14
        monsterHealthLabel?.fontColor = .red
        monsterHealthLabel?.position = CGPoint(x: size.width * 0.7, y: size.height * 0.5 - 60)
        
        if let monsterHealthLabel = monsterHealthLabel {
            addChild(monsterHealthLabel)
        }
    }
    
    private func setupUI() {
        // Use UIManager for UI setup
        UIManager.shared.setupUI(for: self)
        
        // Keep some custom UI elements
        cultivationLabel = SKLabelNode(fontNamed: "Courier")
        cultivationLabel?.text = "修为: \(gameManager.getPlayerCultivation())"
        cultivationLabel?.fontSize = 18
        cultivationLabel?.fontColor = .yellow
        cultivationLabel?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.9)
        
        if let cultivationLabel = cultivationLabel {
            addChild(cultivationLabel)
        }
        
        realmLabel = SKLabelNode(fontNamed: "Courier")
        realmLabel?.text = "境界: \(gameManager.getPlayerRealm())"
        realmLabel?.fontSize = 18
        realmLabel?.fontColor = .cyan
        realmLabel?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.85)
        
        if let realmLabel = realmLabel {
            addChild(realmLabel)
        }
        
        areaLabel = SKLabelNode(fontNamed: "Courier")
        areaLabel?.text = "区域: \(gameManager.getAreaName())"
        areaLabel?.fontSize = 16
        areaLabel?.fontColor = .white
        areaLabel?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.8)
        
        if let areaLabel = areaLabel {
            addChild(areaLabel)
        }
        
        // Battle button
        let battleButton = SKLabelNode(fontNamed: "Courier")
        battleButton.text = "战斗"
        battleButton.name = "battleButton"
        battleButton.fontSize = 24
        battleButton.fontColor = .green
        battleButton.position = CGPoint(x: size.width * 0.5, y: size.height * 0.2)
        
        addChild(battleButton)
        
        // Next area button
        let nextAreaButton = SKLabelNode(fontNamed: "Courier")
        nextAreaButton.text = "下一区域"
        nextAreaButton.name = "nextAreaButton"
        nextAreaButton.fontSize = 18
        nextAreaButton.fontColor = .yellow
        nextAreaButton.position = CGPoint(x: size.width * 0.5, y: size.height * 0.15)
        
        addChild(nextAreaButton)
    }
    
    private func setupBattleArea() {
        // Battle area background
        let battleArea = SKShapeNode(rectOf: CGSize(width: size.width * 0.8, height: size.height * 0.6))
        battleArea.position = CGPoint(x: size.width * 0.5, y: size.height * 0.5)
        battleArea.strokeColor = .white
        battleArea.lineWidth = 2
        battleArea.name = "battleArea"
        
        addChild(battleArea)
    }
    
    // MARK: - Game Logic
    
    private func startCultivation() {
        cultivationTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.cultivate()
        }
    }
    
    private func cultivate() {
        gameManager.cultivate()
        SoundManager.shared.playCultivationSound()
        updateUI()
    }
    
    private func startBattle() {
        guard !isBattling else { return }
        
        isBattling = true
        battleTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.battle()
        }
    }
    
    private func battle() {
        // Player attacks monster
        let playerDamage = gameManager.playerAttack()
        SoundManager.shared.playAttackSound()
        
        // Monster attacks player
        let monsterDamage = gameManager.monsterAttack()
        
        // Update UI
        updateUI()
        
        // Check if monster is defeated
        if gameManager.isMonsterDefeated() {
            monsterDefeated()
            return
        }
        
        // Check if player is defeated
        if gameManager.isPlayerDefeated() {
            playerDefeated()
            return
        }
        
        // Battle effects
        let flashRed = SKAction.colorize(with: .red, colorBlendFactor: 1.0, duration: 0.1)
        let flashBlue = SKAction.colorize(with: .blue, colorBlendFactor: 1.0, duration: 0.1)
        
        monster?.run(SKAction.sequence([flashRed, flashRed.reversed()]))
        player?.run(SKAction.sequence([flashBlue, flashBlue.reversed()]))
        
        // Show damage numbers
        showDamageNumber(playerDamage, at: CGPoint(x: size.width * 0.7, y: size.height * 0.6), color: .yellow)
        showDamageNumber(monsterDamage, at: CGPoint(x: size.width * 0.3, y: size.height * 0.6), color: .red)
    }
    
    private func showDamageNumber(_ damage: Int, at position: CGPoint, color: SKColor) {
        let damageLabel = SKLabelNode(fontNamed: "Courier")
        damageLabel.text = "-\(damage)"
        damageLabel.fontSize = 20
        damageLabel.fontColor = color
        damageLabel.position = position
        damageLabel.name = "damageLabel"
        
        addChild(damageLabel)
        
        // Animate damage number
        let moveUp = SKAction.moveBy(x: 0, y: 50, duration: 0.5)
        let fadeOut = SKAction.fadeOut(withDuration: 0.5)
        let group = SKAction.group([moveUp, fadeOut])
        let remove = SKAction.removeFromParent()
        
        damageLabel.run(SKAction.sequence([group, remove]))
    }
    
    private func monsterDefeated() {
        battleTimer?.invalidate()
        isBattling = false
        
        // Gain experience
        gameManager.defeatMonster()
        SoundManager.shared.playVictorySound()
        
        // Update UI
        updateUI()
        
        // Victory effect
        let victoryLabel = SKLabelNode(fontNamed: "Courier")
        victoryLabel.text = "胜利！"
        victoryLabel.fontSize = 32
        victoryLabel.fontColor = .green
        victoryLabel.position = CGPoint(x: size.width * 0.5, y: size.height * 0.7)
        victoryLabel.name = "victoryLabel"
        
        addChild(victoryLabel)
        
        let wait = SKAction.wait(forDuration: 2.0)
        let remove = SKAction.removeFromParent()
        victoryLabel.run(SKAction.sequence([wait, remove]))
        
        // Spawn new monster after delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) { [weak self] in
            self?.gameManager.spawnMonster()
            self?.updateMonsterSprite()
            self?.updateUI()
        }
    }
    
    private func playerDefeated() {
        battleTimer?.invalidate()
        isBattling = false
        
        // Reset player health
        gameManager.resetPlayer()
        SoundManager.shared.playDefeatSound()
        
        // Update UI
        updateUI()
        
        // Defeat effect
        let defeatLabel = SKLabelNode(fontNamed: "Courier")
        defeatLabel.text = "失败！"
        defeatLabel.fontSize = 32
        defeatLabel.fontColor = .red
        defeatLabel.position = CGPoint(x: size.width * 0.5, y: size.height * 0.7)
        defeatLabel.name = "defeatLabel"
        
        addChild(defeatLabel)
        
        let wait = SKAction.wait(forDuration: 2.0)
        let remove = SKAction.removeFromParent()
        defeatLabel.run(SKAction.sequence([wait, remove]))
    }
    
    private func updateMonsterSprite() {
        // Remove old monster sprite
        monster?.removeFromParent()
        
        // Create new monster sprite
        monster = PixelArtGenerator.createMonsterSprite(type: gameManager.getMonsterName())
        monster?.position = CGPoint(x: size.width * 0.7, y: size.height * 0.5)
        monster?.name = "monster"
        
        if let monster = monster {
            addChild(monster)
        }
    }
    
    private func updateUI() {
        // Update player info
        playerLabel?.text = "修仙者 Lv.\(gameManager.getPlayerLevel())"
        playerHealthLabel?.text = "HP: \(gameManager.getPlayerHealth())/\(gameManager.getPlayerMaxHealth())"
        
        // Update monster info
        monsterLabel?.text = "\(gameManager.getMonsterName()) Lv.\(gameManager.getMonsterLevel())"
        monsterHealthLabel?.text = "HP: \(gameManager.getMonsterHealth())/\(gameManager.getMonsterMaxHealth())"
        
        // Update cultivation info
        cultivationLabel?.text = "修为: \(gameManager.getPlayerCultivation())"
        realmLabel?.text = "境界: \(gameManager.getPlayerRealm())"
        
        // Update area info
        areaLabel?.text = "区域: \(gameManager.getAreaName())"
        
        // Update UIManager
        UIManager.shared.updateHealthBar(currentHealth: gameManager.getPlayerHealth(), maxHealth: gameManager.getPlayerMaxHealth())
        UIManager.shared.updatePlayerInfo(
            level: gameManager.getPlayerLevel(),
            realm: gameManager.getPlayerRealm(),
            health: gameManager.getPlayerHealth(),
            attack: gameManager.getPlayerAttack(),
            defense: gameManager.getPlayerDefense()
        )
        UIManager.shared.updateMonsterInfo(
            name: gameManager.getMonsterName(),
            level: gameManager.getMonsterLevel(),
            health: gameManager.getMonsterHealth()
        )
    }
    
    // MARK: - Touch Handling
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        for touch in touches {
            let location = touch.location(in: self)
            let nodes = nodes(at: location)
            
            for node in nodes {
                if node.name == "battleButton" {
                    startBattle()
                } else if node.name == "nextAreaButton" {
                    gameManager.moveToNextArea()
                    updateUI()
                }
            }
        }
    }
    
    // MARK: - Update
    
    override func update(_ currentTime: TimeInterval) {
        // Called before each frame is rendered
        PerformanceMonitor.shared.frameRendered()
    }
}