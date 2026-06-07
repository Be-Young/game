import SpriteKit

class ObjectPool<T: SKNode> {
    
    // MARK: - Properties
    
    private var availableObjects: [T] = []
    private var activeObjects: [T] = []
    private let initialSize: Int
    private let maxSize: Int
    private let factory: () -> T
    
    // MARK: - Initialization
    
    init(initialSize: Int = 10, maxSize: Int = 100, factory: @escaping () -> T) {
        self.initialSize = initialSize
        self.maxSize = maxSize
        self.factory = factory
        
        // Pre-populate pool
        for _ in 0..<initialSize {
            let object = factory()
            availableObjects.append(object)
        }
    }
    
    // MARK: - Pool Operations
    
    func acquire() -> T {
        var object: T
        
        if availableObjects.isEmpty {
            // Create new object if pool is empty
            object = factory()
        } else {
            // Reuse existing object
            object = availableObjects.removeLast()
        }
        
        // Reset object state
        resetObject(object)
        
        // Add to active objects
        activeObjects.append(object)
        
        return object
    }
    
    func release(_ object: T) {
        // Remove from active objects
        if let index = activeObjects.firstIndex(where: { $0 === object }) {
            activeObjects.remove(at: index)
        }
        
        // Reset object state
        resetObject(object)
        
        // Add back to available pool if under max size
        if availableObjects.count < maxSize {
            availableObjects.append(object)
        }
    }
    
    func releaseAll() {
        for object in activeObjects {
            resetObject(object)
            if availableObjects.count < maxSize {
                availableObjects.append(object)
            }
        }
        activeObjects.removeAll()
    }
    
    // MARK: - Object Management
    
    private func resetObject(_ object: T) {
        // Reset common SKNode properties
        object.position = .zero
        object.alpha = 1.0
        object.setScale(1.0)
        object.zRotation = 0
        object.isHidden = false
        object.removeAllActions()
        object.removeFromParent()
    }
    
    // MARK: - Pool Statistics
    
    func getAvailableCount() -> Int {
        return availableObjects.count
    }
    
    func getActiveCount() -> Int {
        return activeObjects.count
    }
    
    func getTotalCount() -> Int {
        return availableObjects.count + activeObjects.count
    }
    
    // MARK: - Memory Management
    
    func clear() {
        availableObjects.removeAll()
        activeObjects.removeAll()
    }
    
    func resize(newMaxSize: Int) {
        // Remove excess objects from available pool
        while availableObjects.count > newMaxSize {
            availableObjects.removeLast()
        }
    }
    
    // MARK: - Iteration
    
    func iterateActiveObjects(_ closure: (T) -> Void) {
        for object in activeObjects {
            closure(object)
        }
    }
    
    // MARK: - Filtering
    
    func filterActiveObjects(_ predicate: (T) -> Bool) -> [T] {
        return activeObjects.filter(predicate)
    }
}

// MARK: - Specialized Pools

class SpritePool {
    
    // MARK: - Properties
    
    private var spritePool: ObjectPool<SKSpriteNode>
    
    // MARK: - Initialization
    
    init(initialSize: Int = 10, maxSize: Int = 100) {
        spritePool = ObjectPool<SKSpriteNode>(initialSize: initialSize, maxSize: maxSize) {
            return SKSpriteNode()
        }
    }
    
    // MARK: - Sprite Operations
    
    func acquireSprite(named textureName: String) -> SKSpriteNode {
        let sprite = spritePool.acquire()
        sprite.texture = TextureManager.shared.loadTexture(named: textureName)
        return sprite
    }
    
    func acquireSprite(texture: SKTexture) -> SKSpriteNode {
        let sprite = spritePool.acquire()
        sprite.texture = texture
        return sprite
    }
    
    func releaseSprite(_ sprite: SKSpriteNode) {
        spritePool.release(sprite)
    }
    
    // MARK: - Pool Statistics
    
    func getAvailableCount() -> Int {
        return spritePool.getAvailableCount()
    }
    
    func getActiveCount() -> Int {
        return spritePool.getActiveCount()
    }
    
    // MARK: - Memory Management
    
    func clear() {
        spritePool.clear()
    }
}

// MARK: - Label Pool

class LabelPool {
    
    // MARK: - Properties
    
    private var labelPool: ObjectPool<SKLabelNode>
    
    // MARK: - Initialization
    
    init(initialSize: Int = 10, maxSize: Int = 100) {
        labelPool = ObjectPool<SKLabelNode>(initialSize: initialSize, maxSize: maxSize) {
            return SKLabelNode(fontNamed: "Courier")
        }
    }
    
    // MARK: - Label Operations
    
    func acquireLabel(text: String, fontSize: CGFloat = 16, fontColor: UIColor = .white) -> SKLabelNode {
        let label = labelPool.acquire()
        label.text = text
        label.fontSize = fontSize
        label.fontColor = fontColor
        return label
    }
    
    func releaseLabel(_ label: SKLabelNode) {
        labelPool.release(label)
    }
    
    // MARK: - Pool Statistics
    
    func getAvailableCount() -> Int {
        return labelPool.getAvailableCount()
    }
    
    func getActiveCount() -> Int {
        return labelPool.getActiveCount()
    }
    
    // MARK: - Memory Management
    
    func clear() {
        labelPool.clear()
    }
}

// MARK: - Particle Pool

class ParticlePool {
    
    // MARK: - Properties
    
    private var particlePool: ObjectPool<SKEmitterNode>
    
    // MARK: - Initialization
    
    init(initialSize: Int = 5, maxSize: Int = 50) {
        particlePool = ObjectPool<SKEmitterNode>(initialSize: initialSize, maxSize: maxSize) {
            return SKEmitterNode()
        }
    }
    
    // MARK: - Particle Operations
    
    func acquireParticle(emitterFile: String) -> SKEmitterNode {
        let particle = particlePool.acquire()
        particle.particleTexture = TextureManager.shared.loadTexture(named: "particle")
        return particle
    }
    
    func releaseParticle(_ particle: SKEmitterNode) {
        particlePool.release(particle)
    }
    
    // MARK: - Pool Statistics
    
    func getAvailableCount() -> Int {
        return particlePool.getAvailableCount()
    }
    
    func getActiveCount() -> Int {
        return particlePool.getActiveCount()
    }
    
    // MARK: - Memory Management
    
    func clear() {
        particlePool.clear()
    }
}