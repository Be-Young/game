import SpriteKit
import GameplayKit

// MARK: - Screen Types

enum ScreenType: String {
    case game = "game"
    case inventory = "inventory"
    case skills = "skills"
    case settings = "settings"
}

// MARK: - GameScene

class GameScene: SKScene {
    
    // MARK: - Properties
    
    private let gameManager = GameManager.shared
    
    // Game screen nodes
    private var playerSprite: SKSpriteNode?
    private var monsterSprite: SKSpriteNode?
    private var playerLabel: SKLabelNode?
    private var playerHealthLabel: SKLabelNode?
    private var playerManaLabel: SKLabelNode?
    private var cultivationLabel: SKLabelNode?
    private var realmLabel: SKLabelNode?
    private var goldLabel: SKLabelNode?
    private var monsterLabel: SKLabelNode?
    private var monsterHealthLabel: SKLabelNode?
    private var areaLabel: SKLabelNode?
    private var bossLabel: SKLabelNode?
    private var battleButton: SKLabelNode?
    private var nextAreaButton: SKLabelNode?
    private var battleArea: SKShapeNode?
    
    // UI container nodes
    private var statusBar: SKNode?
    private var buttonContainer: SKNode?
    private var infoPanel: SKNode?
    private var skillPanel: SKNode?
    
    // Inventory screen
    private var inventoryBackground: SKShapeNode?
    private var inventoryPanel: SKNode?
    private var inventoryGrid: [SKLabelNode] = []
    private var inventoryPageLabel: SKLabelNode?
    private var inventoryCloseButton: SKLabelNode?
    private var inventoryInfoLabel: SKLabelNode?
    private var equipButton: SKLabelNode?
    private var unequipButton: SKLabelNode?
    private var sellButton: SKLabelNode?
    
    // Skills screen
    private var skillsBackground: SKShapeNode?
    private var skillsPanel: SKNode?
    private var skillsCloseButton: SKLabelNode?
    private var skillInfoLabel: SKLabelNode?
    
    // Settings screen
    private var settingsBackground: SKShapeNode?
    private var settingsPanel: SKNode?
    private var settingsCloseButton: SKLabelNode?
    private var musicVolumeLabel: SKLabelNode?
    private var soundVolumeLabel: SKLabelNode?
    private var autoBattleLabel: SKLabelNode?
    private var autoBattleToggle: SKLabelNode?
    private var resetButton: SKLabelNode?
    
    // Navigation
    private var currentScreen: ScreenType = .game
    private var selectedInventoryIndex: Int = -1
    private var inventoryPage: Int = 0
    
    // Timers
    private var cultivationTimer: Timer?
    private var autoBattleTimer: Timer?
    private var isBattling: Bool = false
    
    // MARK: - Scene Lifecycle
    
    override func didMove(to view: SKView) {
        GameStateManager.shared.loadGameState()
        setupScene()
        startCultivation()
        startAutoBattle()
        updateUI()
    }
    
    override func willMove(from view: SKView) {
        cultivationTimer?.invalidate()
        autoBattleTimer?.invalidate()
        GameStateManager.shared.saveGameState()
    }
    
    // MARK: - Setup
    
    private func setupScene() {
        setupBackground()
        setupGameScreen()
        setupInventoryScreen()
        setupSkillsScreen()
        setupSettingsScreen()
        
        // Hide non-game screens
        inventoryPanel?.hidden = true
        skillsPanel?.hidden = true
        settingsPanel?.hidden = true
    }
    
    private func setupBackground() {
        let backgroundTexture = PixelArtGenerator.createBackgroundTexture(for: gameManager.getAreaName())
        let background = SKSpriteNode(texture: backgroundTexture)
        background.position = CGPoint(x: size.width * 0.5, y: size.height * 0.5)
        background.size = size
        background.zPosition = -1
        addChild(background)
    }
    
    private func setupGameScreen() {
        setupPlayer()
        setupMonster()
        setupInfoLabels()
        setupBattleButtons()
        setupBottomButtons()
    }
    
    private func setupPlayer() {
        playerSprite = PixelArtGenerator.createPlayerSprite()
        playerSprite?.position = CGPoint(x: size.width * 0.25, y: size.height * 0.45)
        playerSprite?.name = "playerSprite"
        addChild(playerSprite ?? SKSpriteNode())
        
        playerLabel = SKLabelNode(fontNamed: "Courier-Bold")
        playerLabel?.text = "修仙者 Lv.\(gameManager.getPlayerLevel())"
        playerLabel?.fontSize = 14
        playerLabel?.fontColor = .white
        playerLabel?.position = CGPoint(x: size.width * 0.25, y: size.height * 0.6)
        addChild(playerLabel!)
    }
    
    private func setupMonster() {
        monsterSprite = PixelArtGenerator.createMonsterSprite(type: gameManager.getMonsterName())
        monsterSprite?.position = CGPoint(x: size.width * 0.7, y: size.height * 0.45)
        monsterSprite?.name = "monsterSprite"
        addChild(monsterSprite ?? SKSpriteNode())
        
        monsterLabel = SKLabelNode(fontNamed: "Courier-Bold")
        monsterLabel?.text = "\(gameManager.getMonsterName()) Lv.\(gameManager.getMonsterLevel())"
        monsterLabel?.fontSize = 14
        monsterLabel?.fontColor = .red
        monsterLabel?.position = CGPoint(x: size.width * 0.7, y: size.height * 0.6)
        addChild(monsterLabel!)
        
        bossLabel = SKLabelNode(fontNamed: "Courier")
        bossLabel?.text = ""
        bossLabel?.fontSize = 12
        bossLabel?.fontColor = .orange
        bossLabel?.position = CGPoint(x: size.width * 0.7, y: size.height * 0.55)
        bossLabel?.hidden = true
        addChild(bossLabel!)
    }
    
    private func setupInfoLabels() {
        // Player HP
        playerHealthLabel = SKLabelNode(fontNamed: "Courier")
        playerHealthLabel?.text = "HP: \(gameManager.getPlayerHealth())/\(gameManager.getPlayerMaxHealth())"
        playerHealthLabel?.fontSize = 12
        playerHealthLabel?.fontColor = .green
        playerHealthLabel?.position = CGPoint(x: size.width * 0.25, y: size.height * 0.52)
        addChild(playerHealthLabel!)
        
        // Player MP
        playerManaLabel = SKLabelNode(fontNamed: "Courier")
        playerManaLabel?.text = "MP: \(gameManager.getPlayerMana())/\(gameManager.getPlayerMaxMana())"
        playerManaLabel?.fontSize = 12
        playerManaLabel?.fontColor = .blue
        playerManaLabel?.position = CGPoint(x: size.width * 0.25, y: size.height * 0.49)
        addChild(playerManaLabel!)
        
        // Cultivation
        cultivationLabel = SKLabelNode(fontNamed: "Courier-Bold")
        cultivationLabel?.text = "修为: \(gameManager.getPlayerCultivation())"
        cultivationLabel?.fontSize = 14
        cultivationLabel?.fontColor = .yellow
        cultivationLabel?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.92)
        addChild(cultivationLabel!)
        
        // Realm
        realmLabel = SKLabelNode(fontNamed: "Courier-Bold")
        realmLabel?.text = "境界: \(gameManager.getPlayerRealm())"
        realmLabel?.fontSize = 14
        realmLabel?.fontColor = .cyan
        realmLabel?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.88)
        addChild(realmLabel!)
        
        // Gold
        goldLabel = SKLabelNode(fontNamed: "Courier-Bold")
        goldLabel?.text = "金币: \(gameManager.getPlayerGold())"
        goldLabel?.fontSize = 14
        goldLabel?.fontColor = .yellow
        goldLabel?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.84)
        addChild(goldLabel!)
        
        // Area
        areaLabel = SKLabelNode(fontNamed: "Courier")
        areaLabel?.text = "区域: \(gameManager.getAreaName())"
        areaLabel?.fontSize = 12
        areaLabel?.fontColor = .white
        areaLabel?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.80)
        addChild(areaLabel!)
    }
    
    private func setupBattleButtons() {
        // Battle button
        battleButton = SKLabelNode(fontNamed: "Courier-Bold")
        battleButton?.text = "⚔ 战斗"
        battleButton?.fontSize = 20
        battleButton?.fontColor = .green
        battleButton?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.25)
        battleButton?.name = "battleButton"
        addChild(battleButton!)
        
        // Next area button
        nextAreaButton = SKLabelNode(fontNamed: "Courier")
        nextAreaButton?.text = "→ 下一区域"
        nextAreaButton?.fontSize = 14
        nextAreaButton?.fontColor = .yellow
        nextAreaButton?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.18)
        nextAreaButton?.name = "nextAreaButton"
        addChild(nextAreaButton!)
        
        // Auto battle indicator
        let autoLabel = SKLabelNode(fontNamed: "Courier")
        autoLabel.text = "自动战斗: \(GameManager.shared.isAutoBattleEnabled ? "开" : "关")"
        autoLabel.fontSize = 10
        autoLabel.fontColor = .white
        autoLabel.position = CGPoint(x: size.width * 0.5, y: size.height * 0.12)
        autoLabel.name = "autoBattleLabel"
        addChild(autoLabel)
        
        // Battle area outline
        battleArea = SKShapeNode(rectOf: CGSize(width: size.width * 0.85, height: size.height * 0.55))
        battleArea?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.42)
        battleArea?.strokeColor = .white
        battleArea?.lineWidth = 2
        battleArea?.fillColor = .clear
        battleArea?.name = "battleArea"
        addChild(battleArea!)
    }
    
    private func setupBottomButtons() {
        buttonContainer = SKNode()
        buttonContainer?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.06)
        
        let buttons: [(text: String, name: String, x: CGFloat)] = [
            ("背包", "inventoryButton", -120),
            ("技能", "skillButton", -40),
            ("设置", "settingsButton", 40)
        ]
        
        for btn in buttons {
            let label = SKLabelNode(fontNamed: "Courier")
            label.text = btn.text
            label.fontSize = 14
            label.fontColor = .white
            label.position = CGPoint(x: btn.x, y: 0)
            label.name = btn.name
            buttonContainer?.addChild(label)
        }
        
        addChild(buttonContainer!)
    }
    
    // MARK: - Inventory Screen
    
    private func setupInventoryScreen() {
        inventoryBackground = SKShapeNode(rectOf: size)
        inventoryBackground?.fillColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.7)
        inventoryBackground?.strokeColor = .clear
        inventoryBackground?.name = "inventoryBackground"
        inventoryBackground?.zPosition = 10
        addChild(inventoryBackground!)
        
        inventoryPanel = SKNode()
        inventoryPanel?.name = "inventoryPanel"
        inventoryPanel?.zPosition = 11
        
        // Panel background
        let panelBg = SKShapeNode(rectOf: CGSize(width: size.width * 0.9, height: size.height * 0.7))
        panelBg.fillColor = UIColor(red: 0.15, green: 0.15, blue: 0.2, alpha: 1.0)
        panelBg.strokeColor = .white
        panelBg.lineWidth = 2
        panelBg.position = CGPoint(x: size.width * 0.5, y: size.height * 0.5)
        inventoryPanel?.addChild(panelBg)
        
        // Title
        let titleLabel = SKLabelNode(fontNamed: "Courier-Bold")
        titleLabel.text = "📦 背包"
        titleLabel.fontSize = 20
        titleLabel.fontColor = .yellow
        titleLabel.position = CGPoint(x: size.width * 0.5, y: size.height * 0.88)
        inventoryPanel?.addChild(titleLabel)
        
        // Close button
        inventoryCloseButton = SKLabelNode(fontNamed: "Courier-Bold")
        inventoryCloseButton?.text = "✕ 关闭"
        inventoryCloseButton?.fontSize = 16
        inventoryCloseButton?.fontColor = .red
        inventoryCloseButton?.position = CGPoint(x: size.width * 0.92, y: size.height * 0.88)
        inventoryCloseButton?.name = "closeInventory"
        inventoryPanel?.addChild(inventoryCloseButton!)
        
        // Equipment info panel
        let infoBg = SKShapeNode(rectOf: CGSize(width: size.width * 0.8, height: 80))
        infoBg.fillColor = UIColor(red: 0.1, green: 0.1, blue: 0.15, alpha: 1.0)
        infoBg.strokeColor = .white
        infoBg.lineWidth = 1
        infoBg.position = CGPoint(x: size.width * 0.5, y: size.height * 0.35)
        inventoryPanel?.addChild(infoBg)
        
        inventoryInfoLabel = SKLabelNode(fontNamed: "Courier")
        inventoryInfoLabel?.text = "选择物品查看详情"
        inventoryInfoLabel?.fontSize = 12
        inventoryInfoLabel?.fontColor = .white
        inventoryInfoLabel?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.32)
        inventoryInfoLabel?.numberOfLines = 4
        inventoryPanel?.addChild(inventoryInfoLabel!)
        
        // Action buttons
        equipButton = SKLabelNode(fontNamed: "Courier-Bold")
        equipButton?.text = "装备"
        equipButton?.fontSize = 14
        equipButton?.fontColor = .green
        equipButton?.position = CGPoint(x: size.width * 0.3, y: size.height * 0.12)
        equipButton?.name = "equipItem"
        equipButton?.hidden = true
        inventoryPanel?.addChild(equipButton!)
        
        unequipButton = SKLabelNode(fontNamed: "Courier-Bold")
        unequipButton?.text = "脱下"
        unequipButton?.fontSize = 14
        unequipButton?.fontColor = .orange
        unequipButton?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.12)
        unequipButton?.name = "unequipItem"
        unequipButton?.hidden = true
        inventoryPanel?.addChild(unequipButton!)
        
        sellButton = SKLabelNode(fontNamed: "Courier-Bold")
        sellButton?.text = "出售"
        sellButton?.fontSize = 14
        sellButton?.fontColor = .yellow
        sellButton?.position = CGPoint(x: size.width * 0.7, y: size.height * 0.12)
        sellButton?.name = "sellItem"
        sellButton?.hidden = true
        inventoryPanel?.addChild(sellButton!)
        
        addChild(inventoryPanel!)
    }
    
    // MARK: - Skills Screen
    
    private func setupSkillsScreen() {
        skillsBackground = SKShapeNode(rectOf: size)
        skillsBackground?.fillColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.7)
        skillsBackground?.strokeColor = .clear
        skillsBackground?.zPosition = 10
        addChild(skillsBackground!)
        
        skillsPanel = SKNode()
        skillsPanel?.name = "skillsPanel"
        skillsPanel?.zPosition = 11
        
        let panelBg = SKShapeNode(rectOf: CGSize(width: size.width * 0.9, height: size.height * 0.7))
        panelBg.fillColor = UIColor(red: 0.15, green: 0.15, blue: 0.2, alpha: 1.0)
        panelBg.strokeColor = .white
        panelBg.lineWidth = 2
        panelBg.position = CGPoint(x: size.width * 0.5, y: size.height * 0.5)
        skillsPanel?.addChild(panelBg)
        
        let titleLabel = SKLabelNode(fontNamed: "Courier-Bold")
        titleLabel.text = "⚡ 技能"
        titleLabel.fontSize = 20
        titleLabel.fontColor = .yellow
        titleLabel.position = CGPoint(x: size.width * 0.5, y: size.height * 0.88)
        skillsPanel?.addChild(titleLabel)
        
        skillsCloseButton = SKLabelNode(fontNamed: "Courier-Bold")
        skillsCloseButton?.text = "✕ 关闭"
        skillsCloseButton?.fontSize = 16
        skillsCloseButton?.fontColor = .red
        skillsCloseButton?.position = CGPoint(x: size.width * 0.92, y: size.height * 0.88)
        skillsCloseButton?.name = "closeSkills"
        skillsPanel?.addChild(skillsCloseButton!)
        
        skillInfoLabel = SKLabelNode(fontNamed: "Courier")
        skillInfoLabel?.text = ""
        skillInfoLabel?.fontSize = 12
        skillInfoLabel?.fontColor = .white
        skillInfoLabel?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.5)
        skillInfoLabel?.numberOfLines = 6
        skillsPanel?.addChild(skillInfoLabel!)
        
        addChild(skillsPanel!)
    }
    
    // MARK: - Settings Screen
    
    private func setupSettingsScreen() {
        settingsBackground = SKShapeNode(rectOf: size)
        settingsBackground?.fillColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.7)
        settingsBackground?.strokeColor = .clear
        settingsBackground?.zPosition = 10
        addChild(settingsBackground!)
        
        settingsPanel = SKNode()
        settingsPanel?.name = "settingsPanel"
        settingsPanel?.zPosition = 11
        
        let panelBg = SKShapeNode(rectOf: CGSize(width: size.width * 0.9, height: size.height * 0.7))
        panelBg.fillColor = UIColor(red: 0.15, green: 0.15, blue: 0.2, alpha: 1.0)
        panelBg.strokeColor = .white
        panelBg.lineWidth = 2
        panelBg.position = CGPoint(x: size.width * 0.5, y: size.height * 0.5)
        settingsPanel?.addChild(panelBg)
        
        let titleLabel = SKLabelNode(fontNamed: "Courier-Bold")
        titleLabel.text = "⚙ 设置"
        titleLabel.fontSize = 20
        titleLabel.fontColor = .yellow
        titleLabel.position = CGPoint(x: size.width * 0.5, y: size.height * 0.88)
        settingsPanel?.addChild(titleLabel)
        
        settingsCloseButton = SKLabelNode(fontNamed: "Courier-Bold")
        settingsCloseButton?.text = "✕ 关闭"
        settingsCloseButton?.fontSize = 16
        settingsCloseButton?.fontColor = .red
        settingsCloseButton?.position = CGPoint(x: size.width * 0.92, y: size.height * 0.88)
        settingsCloseButton?.name = "closeSettings"
        settingsPanel?.addChild(settingsCloseButton!)
        
        autoBattleLabel = SKLabelNode(fontNamed: "Courier")
        autoBattleLabel?.text = "自动战斗: 关"
        autoBattleLabel?.fontSize = 14
        autoBattleLabel?.fontColor = .white
        autoBattleLabel?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.65)
        settingsPanel?.addChild(autoBattleLabel!)
        
        autoBattleToggle = SKLabelNode(fontNamed: "Courier-Bold")
        autoBattleToggle?.text = "点击切换"
        autoBattleToggle?.fontSize = 14
        autoBattleToggle?.fontColor = .green
        autoBattleToggle?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.59)
        autoBattleToggle?.name = "toggleAutoBattle"
        settingsPanel?.addChild(autoBattleToggle!)
        
        resetButton = SKLabelNode(fontNamed: "Courier-Bold")
        resetButton?.text = "重置游戏"
        resetButton?.fontSize = 14
        resetButton?.fontColor = .red
        resetButton?.position = CGPoint(x: size.width * 0.5, y: size.height * 0.45)
        resetButton?.name = "resetGame"
        settingsPanel?.addChild(resetButton!)
        
        addChild(settingsPanel!)
    }
    
    // MARK: - Timers
    
    private func startCultivation() {
        cultivationTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.cultivate()
        }
    }
    
    private func startAutoBattle() {
        autoBattleTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            self?.checkAutoBattle()
        }
    }
    
    private func cultivate() {
        gameManager.cultivate()
        updateUI()
    }
    
    private func checkAutoBattle() {
        guard GameManager.shared.isAutoBattleEnabled && !isBattling else { return }
        
        let now = Date()
        guard gameManager.shouldBattle(now: now) else { return }
        
        performBattleRound()
    }
    
    // MARK: - Battle
    
    private func startBattle() {
        guard !isBattling else { return }
        isBattling = true
        
        // Player attacks
        let playerDamage = gameManager.playerAttack()
        SoundManager.shared.playAttackSound()
        
        // Show damage
        showDamageNumber(playerDamage, at: CGPoint(x: size.width * 0.7, y: size.height * 0.55), color: .yellow, isCrit: false)
        
        // Monster attacks back
        let monsterDamage = gameManager.monsterAttack()
        if monsterDamage > 0 {
            showDamageNumber(monsterDamage, at: CGPoint(x: size.width * 0.25, y: size.height * 0.55), color: .red, isCrit: false)
        }
        
        // Check results
        if gameManager.isMonsterDefeated() {
            monsterDefeated()
        } else if gameManager.isPlayerDefeated() {
            playerDefeated()
        }
        
        updateUI()
        isBattling = false
    }
    
    private func performBattleRound() {
        let now = Date()
        guard gameManager.shouldBattle(now: now) else { return }
        gameManager.recordBattleTime()
        
        startBattle()
    }
    
    private func monsterDefeated() {
        gameManager.defeatMonster()
        SoundManager.shared.playVictorySound()
        
        // Victory effect
        let victoryLabel = SKLabelNode(fontNamed: "Courier-Bold")
        victoryLabel.text = gameManager.getMonsterIsBoss() ? "👑 BOSS 胜利！" : "🎉 胜利！"
        victoryLabel.fontSize = 24
        victoryLabel.fontColor = gameManager.getMonsterIsBoss() ? .orange : .green
        victoryLabel.position = CGPoint(x: size.width * 0.5, y: size.height * 0.7)
        addChild(victoryLabel)
        
        let fade = SKAction.fadeOut(withDuration: 1.0)
        let remove = SKAction.removeFromParent()
        victoryLabel.run(SKAction.sequence([SKAction.wait(forDuration: 1.5), fade, remove]))
        
        // Spawn new monster
        updateMonsterSprite()
    }
    
    private func playerDefeated() {
        gameManager.playerDied()
        SoundManager.shared.playDefeatSound()
        
        let defeatLabel = SKLabelNode(fontNamed: "Courier-Bold")
        defeatLabel.text = "💀 失败！"
        defeatLabel.fontSize = 24
        defeatLabel.fontColor = .red
        defeatLabel.position = CGPoint(x: size.width * 0.5, y: size.height * 0.7)
        addChild(defeatLabel)
        
        let fade = SKAction.fadeOut(withDuration: 1.0)
        let remove = SKAction.removeFromParent()
        defeatLabel.run(SKAction.sequence([SKAction.wait(forDuration: 1.5), fade, remove]))
    }
    
    private func updateMonsterSprite() {
        monsterSprite?.removeFromParent()
        monsterSprite = PixelArtGenerator.createMonsterSprite(type: gameManager.getMonsterName())
        monsterSprite?.position = CGPoint(x: size.width * 0.7, y: size.height * 0.45)
        addChild(monsterSprite!)
    }
    
    // MARK: - Damage Numbers
    
    private func showDamageNumber(_ damage: Int, at position: CGPoint, color: SKColor, isCrit: Bool) {
        let label = SKLabelNode(fontNamed: "Courier-Bold")
        label.text = isCrit ? "💥-\(damage)" : "-\(damage)"
        label.fontSize = isCrit ? 24 : 18
        label.fontColor = color
        label.position = position
        
        addChild(label)
        
        let moveUp = SKAction.moveBy(x: 0, y: 40, duration: 0.4)
        let fadeOut = SKAction.fadeOut(withDuration: 0.3)
        let remove = SKAction.removeFromParent()
        
        label.run(SKAction.sequence([moveUp, fadeOut, remove]))
    }
    
    // MARK: - UI Updates
    
    private func updateUI() {
        let gm = gameManager
        
        // Player labels
        playerLabel?.text = "修仙者 Lv.\(gm.getPlayerLevel())"
        playerHealthLabel?.text = "HP: \(gm.getPlayerHealth())/\(gm.getPlayerMaxHealth())"
        playerManaLabel?.text = "MP: \(gm.getPlayerMana())/\(gm.getPlayerMaxMana())"
        
        // Monster labels
        monsterLabel?.text = "\(gm.getMonsterName()) Lv.\(gm.getMonsterLevel())"
        monsterHealthLabel?.removeFromParent()
        
        monsterHealthLabel = SKLabelNode(fontNamed: "Courier")
        monsterHealthLabel?.text = "HP: \(gm.getMonsterHealth())/\(gm.getMonsterMaxHealth())"
        monsterHealthLabel?.fontSize = 12
        monsterHealthLabel?.fontColor = .green
        monsterHealthLabel?.position = CGPoint(x: size.width * 0.7, y: size.height * 0.52)
        addChild(monsterHealthLabel!)
        
        // Boss label
        if gm.getMonsterIsBoss() {
            bossLabel?.text = "👑 BOSS"
            bossLabel?.hidden = false
        } else {
            bossLabel?.hidden = true
        }
        
        // Info labels
        cultivationLabel?.text = "修为: \(gm.getPlayerCultivation())"
        realmLabel?.text = "境界: \(gm.getPlayerRealm())"
        goldLabel?.text = "金币: \(gm.getPlayerGold())"
        areaLabel?.text = "区域: \(gm.getAreaName())"
        
        // Battle button state
        if gm.isMonsterDefeated() {
            battleButton?.text = "⚔ 继续"
            battleButton?.fontColor = .green
        } else if gm.isPlayerDefeated() {
            battleButton?.text = "💀 复活"
            battleButton?.fontColor = .red
        } else {
            battleButton?.text = "⚔ 战斗"
            battleButton?.fontColor = .green
        }
        
        // Next area button
        if let nextArea = gm.getNextArea() {
            if nextArea.canUnlock(playerLevel: gm.getPlayerLevel()) {
                nextAreaButton?.text = "→ \(nextArea.name)"
                nextAreaButton?.fontColor = .yellow
            } else {
                nextAreaButton?.text = "🔒 等级 \(nextArea.minLevel)"
                nextAreaButton?.fontColor = .gray
            }
        } else {
            nextAreaButton?.text = "🏆 已达终点"
            nextAreaButton?.fontColor = .gray
        }
        
        // Update auto battle label
        if let children = buttonContainer?.children {
            for child in children {
                if child.name == "autoBattleLabel" {
                    child.text = "自动战斗: \(GameManager.shared.isAutoBattleEnabled ? "开" : "关")"
                }
            }
        }
    }
    
    // MARK: - Touch Handling
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        
        switch currentScreen {
        case .game:
            handleGameTouch(at: location)
        case .inventory:
            handleInventoryTouch(at: location)
        case .skills:
            handleSkillsTouch(at: location)
        case .settings:
            handleSettingsTouch(at: location)
        }
    }
    
    private func handleGameTouch(at location: CGPoint) {
        let nodes = nodes(at: location)
        
        for node in nodes {
            switch node.name {
            case "battleButton":
                if gameManager.isPlayerDefeated() {
                    gameManager.playerDied()
                }
                startBattle()
            case "nextAreaButton":
                if gameManager.canMoveToNextArea() {
                    gameManager.moveToNextArea()
                    updateMonsterSprite()
                    setupBackground()
                    updateUI()
                }
            case "inventoryButton":
                currentScreen = .inventory
                showInventoryScreen()
            case "skillButton":
                currentScreen = .skills
                showSkillsScreen()
            case "settingsButton":
                currentScreen = .settings
                showSettingsScreen()
            default:
                break
            }
            return
        }
    }
    
    private func handleInventoryTouch(at location: CGPoint) {
        let nodes = nodes(at: location)
        
        for node in nodes {
            switch node.name {
            case "closeInventory":
                currentScreen = .game
                hideInventoryScreen()
            case "equipItem":
                if selectedInventoryIndex >= 0 {
                    equipSelectedItem()
                }
            case "unequipItem":
                unequipCurrentItem()
            case "sellItem":
                if selectedInventoryIndex >= 0 {
                    sellSelectedItem()
                }
            default:
                // Check inventory grid items
                if let label = node as? SKLabelNode,
                   let indexStr = label.text?.prefix(1),
                   let index = Int(indexStr),
                   index >= 0 && index < 20 {
                    selectInventoryItem(at: index)
                }
            }
            return
        }
    }
    
    private func handleSkillsTouch(at location: CGPoint) {
        let nodes = nodes(at: location)
        
        for node in nodes {
            switch node.name {
            case "closeSkills":
                currentScreen = .game
                hideSkillsScreen()
            default:
                break
            }
            return
        }
    }
    
    private func handleSettingsTouch(at location: CGPoint) {
        let nodes = nodes(at: location)
        
        for node in nodes {
            switch node.name {
            case "closeSettings":
                currentScreen = .game
                hideSettingsScreen()
            case "toggleAutoBattle":
                GameManager.shared.toggleAutoBattle()
                updateAutoBattleLabel()
            case "resetGame":
                resetGame()
            default:
                break
            }
            return
        }
    }
    
    // MARK: - Screen Management
    
    private func showInventoryScreen() {
        inventoryPanel?.hidden = false
        updateInventoryGrid()
        clearInventorySelection()
    }
    
    private func hideInventoryScreen() {
        inventoryPanel?.hidden = true
        clearInventorySelection()
    }
    
    private func showSkillsScreen() {
        skillsPanel?.hidden = false
        updateSkillsPanel()
    }
    
    private func hideSkillsScreen() {
        skillsPanel?.hidden = true
    }
    
    private func showSettingsScreen() {
        settingsPanel?.hidden = false
        updateSettingsPanel()
    }
    
    private func hideSettingsScreen() {
        settingsPanel?.hidden = true
    }
    
    // MARK: - Inventory Logic
    
    private func updateInventoryGrid() {
        // Remove old grid items
        for item in inventoryGrid {
            item.removeFromParent()
        }
        inventoryGrid.removeAll()
        
        let player = gameManager.getPlayer()
        let gridWidth: CGFloat = size.width * 0.7
        let cellSize: CGFloat = 50
        let cols = 4
        let startX = (size.width * 0.9 - gridWidth) / 2 + size.width * 0.05
        let startY = size.height * 0.25
        
        for i in 0..<20 {
            let col = i % cols
            let row = i / cols
            
            let x = startX + col * (cellSize + 5)
            let y = startY - row * (cellSize + 5)
            
            let label = SKLabelNode(fontNamed: "Courier")
            label.fontSize = 12
            label.fontColor = .white
            label.position = CGPoint(x: x + cellSize / 2, y: y + cellSize / 2)
            label.name = "\(i)"
            
            if i < player.inventory.count {
                let item = player.inventory[i]
                label.text = item.name.prefix(2)
                label.fontColor = item.rarity.color
            } else {
                label.text = "\(i)"
                label.fontColor = .gray
            }
            
            inventoryPanel?.addChild(label)
            inventoryGrid.append(label)
        }
    }
    
    private func selectInventoryItem(at index: Int) {
        clearInventorySelection()
        selectedInventoryIndex = index
        
        let player = gameManager.getPlayer()
        guard index < player.inventory.count else { return }
        
        let item = player.inventory[index]
        
        // Update info label
        inventoryInfoLabel?.text = "名称: \(item.name)\n类型: \(itemTypeLabel(item.type))\n品质: \(item.rarity.colorName)\n\n攻击+\(item.attackBonus) 防御+\(item.defenseBonus) 生命+\(item.healthBonus)\n等级需求: \(item.levelRequirement)"
        
        // Show action buttons
        equipButton?.hidden = false
        sellButton?.hidden = false
        
        // Show unequip if item matches slot
        let hasCurrent = player.weapon?.type == item.type || player.armor?.type == item.type || player.accessory?.type == item.type
        unequipButton?.hidden = !hasCurrent
    }
    
    private func clearInventorySelection() {
        selectedInventoryIndex = -1
        inventoryInfoLabel?.text = "选择物品查看详情"
        equipButton?.hidden = true
        unequipButton?.hidden = true
        sellButton?.hidden = true
    }
    
    private func equipSelectedItem() {
        guard selectedInventoryIndex >= 0 else { return }
        let player = gameManager.getPlayer()
        guard selectedInventoryIndex < player.inventory.count else { return }
        
        let item = player.inventory[selectedInventoryIndex]
        player.equip(item)
        player.inventory.remove(at: selectedInventoryIndex)
        
        updateInventoryGrid()
        updateUI()
        clearInventorySelection()
    }
    
    private func unequipCurrentItem() {
        let player = gameManager.getPlayer()
        
        // Find which slot matches selected item
        if let weapon = player.weapon, selectedInventoryIndex < player.inventory.count,
           player.inventory[selectedInventoryIndex].id == weapon.id {
            player.unequip(.weapon)
        } else if let armor = player.armor, selectedInventoryIndex < player.inventory.count,
                  player.inventory[selectedInventoryIndex].id == armor.id {
            player.unequip(.armor)
        } else if let accessory = player.accessory, selectedInventoryIndex < player.inventory.count,
                  player.inventory[selectedInventoryIndex].id == accessory.id {
            player.unequip(.accessory)
        }
        
        updateInventoryGrid()
        updateUI()
        clearInventorySelection()
    }
    
    private func sellSelectedItem() {
        guard selectedInventoryIndex >= 0 else { return }
        let player = gameManager.getPlayer()
        guard selectedInventoryIndex < player.inventory.count else { return }
        
        let item = player.inventory[selectedInventoryIndex]
        let sellPrice = item.rarity.rawValue * 10 + (item.attackBonus + item.defenseBonus + item.healthBonus)
        
        player.addGold(sellPrice)
        player.inventory.remove(at: selectedInventoryIndex)
        
        SoundManager.shared.playVictorySound()
        updateInventoryGrid()
        updateUI()
        clearInventorySelection()
    }
    
    private func itemTypeLabel(_ type: EquipmentType) -> String {
        switch type {
        case .weapon: return "武器"
        case .armor: return "防具"
        case .accessory: return "饰品"
        }
    }
    
    // MARK: - Skills Logic
    
    private func updateSkillsPanel() {
        SkillManager.shared.setupPlayerSkills()
        
        var text = ""
        for (id, skill) in SkillManager.shared.playerSkills {
            let info = skill.skill
            let cd = SkillManager.shared.isOnCooldown(skillId: id) ? " ⏳冷却中" : ""
            text += "\(info.name) (Lv.\(skill.level))\n"
            text += "  \(info.description)\n"
            text += "  MP: \(info.manaCost) | 伤害倍率: \(info.powerMultiplier)x\(cd)\n\n"
        }
        
        if text.isEmpty {
            text = "还没有解锁技能\n\n升级后可学习新技能"
        }
        
        skillInfoLabel?.text = text
    }
    
    // MARK: - Settings Logic
    
    private func updateSettingsPanel() {
        autoBattleLabel?.text = "自动战斗: \(GameManager.shared.isAutoBattleEnabled ? "开" : "关")"
    }
    
    private func updateAutoBattleLabel() {
        autoBattleLabel?.text = "自动战斗: \(GameManager.shared.isAutoBattleEnabled ? "开" : "关")"
    }
    
    // MARK: - Reset
    
    private func resetGame() {
        // Clear save data
        let defaults = UserDefaults.standard
        defaults.removeObject(forKey: "gameSave")
        
        // Reset game state
        GameStateManager.shared.resetGameState()
        
        // Reset player
        gameManager.getPlayer().health = 100
        gameManager.getPlayer().maxHealth = 100
        gameManager.getPlayer().attack = 10
        gameManager.getPlayer().defense = 5
        gameManager.getPlayer().cultivation = 0
        gameManager.getPlayer().level = 1
        gameManager.getPlayer().realm = "炼气"
        gameManager.getPlayer().mana = 100
        gameManager.getPlayer().maxMana = 100
        gameManager.getPlayer().gold = 0
        gameManager.getPlayer().inventory.removeAll()
        
        gameManager.spawnMonster()
        updateUI()
        
        currentScreen = .game
        hideSettingsScreen()
    }
}
