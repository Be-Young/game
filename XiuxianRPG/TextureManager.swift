import SpriteKit

class TextureManager {
    
    // MARK: - Singleton
    
    static let shared = TextureManager()
    
    // MARK: - Properties
    
    private var textureCache: [String: SKTexture] = [:]
    private var textureAtlases: [String: SKTextureAtlas] = [:]
    
    // MARK: - Initialization
    
    private init() {
        preloadTextures()
    }
    
    // MARK: - Texture Loading
    
    func loadTexture(named name: String) -> SKTexture {
        // Check cache first
        if let cachedTexture = textureCache[name] {
            return cachedTexture
        }
        
        // Load texture
        let texture = SKTexture(imageNamed: name)
        
        // Cache texture
        textureCache[name] = texture
        
        return texture
    }
    
    func loadTextureAtlas(named name: String) -> SKTextureAtlas {
        // Check cache first
        if let cachedAtlas = textureAtlases[name] {
            return cachedAtlas
        }
        
        // Load texture atlas
        let atlas = SKTextureAtlas(named: name)
        
        // Cache texture atlas
        textureAtlases[name] = atlas
        
        return atlas
    }
    
    // MARK: - Preloading
    
    private func preloadTextures() {
        // Preload common textures
        let commonTextures = [
            "player",
            "monster",
            "background",
            "button",
            "icon"
        ]
        
        for textureName in commonTextures {
            _ = loadTexture(named: textureName)
        }
    }
    
    // MARK: - Texture Management
    
    func clearCache() {
        textureCache.removeAll()
        textureAtlases.removeAll()
    }
    
    func removeTexture(named name: String) {
        textureCache.removeValue(forKey: name)
    }
    
    func getCacheSize() -> Int {
        return textureCache.count
    }
    
    // MARK: - Memory Management
    
    func didReceiveMemoryWarning() {
        // Clear texture cache
        clearCache()
        
        // Recreate essential textures
        preloadTextures()
        
        print("TextureManager: Cleared texture cache due to memory warning")
    }
    
    // MARK: - Texture Optimization
    
    func optimizeTexture(_ texture: SKTexture) -> SKTexture {
        // Create optimized texture with reduced quality
        let optimizedTexture = texture
        
        // Set texture filtering mode
        optimizedTexture.filteringMode = .nearest // For pixel art
        
        return optimizedTexture
    }
    
    func createTextureFromColor(_ color: UIColor, size: CGSize) -> SKTexture {
        let key = "color_\(color)_\(size.width)x\(size.height)"
        
        if let cachedTexture = textureCache[key] {
            return cachedTexture
        }
        
        UIGraphicsBeginImageContext(size)
        guard let context = UIGraphicsGetCurrentContext() else {
            UIGraphicsEndImageContext()
            return SKTexture()
        }
        
        context.setFillColor(color.cgColor)
        context.fill(CGRect(origin: .zero, size: size))
        
        guard let image = UIGraphicsGetImageFromCurrentImageContext() else {
            UIGraphicsEndImageContext()
            return SKTexture()
        }
        
        UIGraphicsEndImageContext()
        
        let texture = SKTexture(image: image)
        textureCache[key] = texture
        
        return texture
    }
    
    // MARK: - Sprite Creation
    
    func createSprite(named name: String) -> SKSpriteNode {
        let texture = loadTexture(named: name)
        let sprite = SKSpriteNode(texture: texture)
        return sprite
    }
    
    func createSprite(from texture: SKTexture, size: CGSize) -> SKSpriteNode {
        let sprite = SKSpriteNode(texture: texture)
        sprite.size = size
        return sprite
    }
    
    // MARK: - Animation Support
    
    func createAnimation(textures: [SKTexture], timePerFrame: TimeInterval) -> SKAction {
        return SKAction.animate(with: textures, timePerFrame: timePerFrame)
    }
    
    func createAnimation(atlas: SKTextureAtlas, prefix: String, timePerFrame: TimeInterval) -> SKAction {
        var textures: [SKTexture] = []
        
        for textureName in atlas.textureNames.sorted() {
            if textureName.hasPrefix(prefix) {
                textures.append(atlas.textureNamed(textureName))
            }
        }
        
        return SKAction.animate(with: textures, timePerFrame: timePerFrame)
    }
    
    // MARK: - Texture Generation
    
    func generatePixelTexture(width: Int, height: Int, pixelData: [[UIColor]]) -> SKTexture {
        UIGraphicsBeginImageContext(CGSize(width: width, height: height))
        
        guard let context = UIGraphicsGetCurrentContext() else {
            UIGraphicsEndImageContext()
            return SKTexture()
        }
        
        for y in 0..<height {
            for x in 0..<width {
                let color = pixelData[y][x]
                context.setFillColor(color.cgColor)
                context.fill(CGRect(x: x, y: y, width: 1, height: 1))
            }
        }
        
        guard let image = UIGraphicsGetImageFromCurrentImageContext() else {
            UIGraphicsEndImageContext()
            return SKTexture()
        }
        
        UIGraphicsEndImageContext()
        
        let texture = SKTexture(image: image)
        texture.filteringMode = .nearest
        
        return texture
    }
    
    // MARK: - Texture Sharing
    
    func shareTexture(_ texture: SKTexture, with key: String) {
        textureCache[key] = texture
    }
    
    func getSharedTexture(forKey key: String) -> SKTexture? {
        return textureCache[key]
    }
}