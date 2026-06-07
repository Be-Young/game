import SpriteKit

class UIManager {
    
    // MARK: - Singleton
    
    static let shared = UIManager()
    
    // MARK: - Properties
    
    private weak var currentScene: SKScene?
    private var uiElements: [String: SKNode] = [:]
    
    // MARK: - Initialization
    
    private init() {}
    
    // MARK: - Setup
    
    func setupUI(for scene: SKScene) {
        currentScene = scene
        uiElements.removeAll()
        
        createMainUI()
    }
    
    // MARK: - UI Creation
    
    private func createMainUI() {
        guard let scene = currentScene else { return }
        
        // Create status bar
        createStatusBar()
        
        // Create action buttons
        createActionButtons()
        
        // Create info panels
        createInfoPanels()
    }
    
    private func createStatusBar() {
        guard let scene = currentScene else { return }
        
        let statusBar = SKNode()
        statusBar.name = "statusBar"
        statusBar.position = CGPoint(x: scene.size.width * 0.5, y: scene.size.height * 0.95)
        
        // Health bar background
        let healthBarBackground = SKShapeNode(rectOf: CGSize(width: 200, height: 20))
        healthBarBackground.fillColor = .gray
        healthBarBackground.strokeColor = .white
        healthBarBackground.name = "healthBarBackground"
        healthBarBackground.position = CGPoint(x: 0, y: 0)
        
        // Health bar
        let healthBar = SKShapeNode(rectOf: CGSize(width: 200, height: 20))
        healthBar.fillColor = .green
        healthBar.strokeColor = .clear
        healthBar.name = "healthBar"
        healthBar.position = CGPoint(x: 0, y: 0)
        
        // Health label
        let healthLabel = SKLabelNode(fontNamed: "Courier")
        healthLabel.text = "HP: 100/100"
        healthLabel.fontSize = 12
        healthLabel.fontColor = .white
        healthLabel.name = "healthLabel"
        healthLabel.position = CGPoint(x: 0, y: -5)
        
        statusBar.addChild(healthBarBackground)
        statusBar.addChild(healthBar)
        statusBar.addChild(healthLabel)
        
        scene.addChild(statusBar)
        uiElements["statusBar"] = statusBar
    }
    
    private func createActionButtons() {
        guard let scene = currentScene else { return }
        
        let buttonContainer = SKNode()
        buttonContainer.name = "buttonContainer"
        buttonContainer.position = CGPoint(x: scene.size.width * 0.5, y: scene.size.height * 0.1)
        
        // Attack button
        let attackButton = createButton(text: "攻击", name: "attackButton", color: .red)
        attackButton.position = CGPoint(x: -80, y: 0)
        
        // Cultivate button
        let cultivateButton = createButton(text: "修炼", name: "cultivateButton", color: .blue)
        cultivateButton.position = CGPoint(x: 0, y: 0)
        
        // Inventory button
        let inventoryButton = createButton(text: "背包", name: "inventoryButton", color: .yellow)
        inventoryButton.position = CGPoint(x: 80, y: 0)
        
        buttonContainer.addChild(attackButton)
        buttonContainer.addChild(cultivateButton)
        buttonContainer.addChild(inventoryButton)
        
        scene.addChild(buttonContainer)
        uiElements["buttonContainer"] = buttonContainer
    }
    
    private func createInfoPanels() {
        guard let scene = currentScene else { return }
        
        // Player info panel
        let playerPanel = createInfoPanel(title: "修仙者信息", position: CGPoint(x: scene.size.width * 0.2, y: scene.size.height * 0.7))
        playerPanel.name = "playerPanel"
        
        // Monster info panel
        let monsterPanel = createInfoPanel(title: "怪物信息", position: CGPoint(x: scene.size.width * 0.8, y: scene.size.height * 0.7))
        monsterPanel.name = "monsterPanel"
        
        scene.addChild(playerPanel)
        scene.addChild(monsterPanel)
        
        uiElements["playerPanel"] = playerPanel
        uiElements["monsterPanel"] = monsterPanel
    }
    
    // MARK: - Helper Methods
    
    private func createButton(text: String, name: String, color: UIColor) -> SKNode {
        let button = SKNode()
        button.name = name
        
        let background = SKShapeNode(rectOf: CGSize(width: 80, height: 40))
        background.fillColor = color
        background.strokeColor = .white
        background.lineWidth = 2
        
        let label = SKLabelNode(fontNamed: "Courier")
        label.text = text
        label.fontSize = 16
        label.fontColor = .white
        label.verticalAlignmentMode = .center
        
        button.addChild(background)
        button.addChild(label)
        
        return button
    }
    
    private func createInfoPanel(title: String, position: CGPoint) -> SKNode {
        let panel = SKNode()
        panel.position = position
        
        let background = SKShapeNode(rectOf: CGSize(width: 150, height: 100))
        background.fillColor = UIColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 0.8)
        background.strokeColor = .white
        background.lineWidth = 1
        
        let titleLabel = SKLabelNode(fontNamed: "Courier")
        titleLabel.text = title
        titleLabel.fontSize = 14
        titleLabel.fontColor = .yellow
        titleLabel.position = CGPoint(x: 0, y: 35)
        
        let infoLabel = SKLabelNode(fontNamed: "Courier")
        infoLabel.text = "等级: 1\n生命: 100\n攻击: 10\n防御: 5"
        infoLabel.fontSize = 10
        infoLabel.fontColor = .white
        infoLabel.numberOfLines = 4
        infoLabel.position = CGPoint(x: 0, y: -10)
        infoLabel.name = "infoLabel"
        
        panel.addChild(background)
        panel.addChild(titleLabel)
        panel.addChild(infoLabel)
        
        return panel
    }
    
    // MARK: - UI Updates
    
    func updateHealthBar(currentHealth: Int, maxHealth: Int) {
        guard let statusBar = uiElements["statusBar"] as? SKNode else { return }
        
        let healthPercentage = CGFloat(currentHealth) / CGFloat(maxHealth)
        let barWidth = 200 * healthPercentage
        
        if let healthBar = statusBar.childNode(withName: "healthBar") as? SKShapeNode {
            healthBar.removeFromParent()
            
            let newHealthBar = SKShapeNode(rectOf: CGSize(width: barWidth, height: 20))
            newHealthBar.fillColor = healthPercentage > 0.5 ? .green : (healthPercentage > 0.25 ? .yellow : .red)
            newHealthBar.strokeColor = .clear
            newHealthBar.name = "healthBar"
            newHealthBar.position = CGPoint(x: -(200 - barWidth) / 2, y: 0)
            
            statusBar.addChild(newHealthBar)
        }
        
        if let healthLabel = statusBar.childNode(withName: "healthLabel") as? SKLabelNode {
            healthLabel.text = "HP: \(currentHealth)/\(maxHealth)"
        }
    }
    
    func updatePlayerInfo(level: Int, realm: String, health: Int, attack: Int, defense: Int) {
        guard let playerPanel = uiElements["playerPanel"] as? SKNode else { return }
        
        if let infoLabel = playerPanel.childNode(withName: "infoLabel") as? SKLabelNode {
            infoLabel.text = "等级: \(level)\n境界: \(realm)\n生命: \(health)\n攻击: \(attack)\n防御: \(defense)"
        }
    }
    
    func updateMonsterInfo(name: String, level: Int, health: Int) {
        guard let monsterPanel = uiElements["monsterPanel"] as? SKNode else { return }
        
        if let infoLabel = monsterPanel.childNode(withName: "infoLabel") as? SKLabelNode {
            infoLabel.text = "名称: \(name)\n等级: \(level)\n生命: \(health)"
        }
    }
    
    // MARK: - Button Actions
    
    func handleButtonTap(at location: CGPoint) {
        guard let scene = currentScene else { return }
        
        let nodes = scene.nodes(at: location)
        
        for node in nodes {
            if let buttonName = node.name {
                switch buttonName {
                case "attackButton":
                    handleAttackButton()
                case "cultivateButton":
                    handleCultivateButton()
                case "inventoryButton":
                    handleInventoryButton()
                default:
                    break
                }
            }
        }
    }
    
    private func handleAttackButton() {
        // This would trigger an attack in the game
        print("Attack button tapped")
    }
    
    private func handleCultivateButton() {
        // This would start cultivation
        print("Cultivate button tapped")
    }
    
    private func handleInventoryButton() {
        // This would open inventory
        print("Inventory button tapped")
    }
    
    // MARK: - Cleanup
    
    func cleanup() {
        uiElements.removeAll()
        currentScene = nil
    }
}