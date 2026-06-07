import SpriteKit

class PixelArtGenerator {
    
    // MARK: - Player Sprites
    
    static func createPlayerSprite() -> SKSpriteNode {
        let texture = createPlayerTexture()
        let sprite = SKSpriteNode(texture: texture)
        sprite.size = CGSize(width: 32, height: 32)
        return sprite
    }
    
    private static func createPlayerTexture() -> SKTexture {
        let size = CGSize(width: 16, height: 16)
        UIGraphicsBeginImageContext(size)
        
        guard let context = UIGraphicsGetCurrentContext() else {
            UIGraphicsEndImageContext()
            return SKTexture()
        }
        
        // Draw pixel art character
        let pixelSize: CGFloat = 1.0
        
        // Body (blue robe)
        context.setFillColor(UIColor.blue.cgColor)
        for x in 4...11 {
            for y in 6...12 {
                context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
            }
        }
        
        // Head
        context.setFillColor(UIColor(red: 1.0, green: 0.8, blue: 0.6, alpha: 1.0).cgColor)
        for x in 5...10 {
            for y in 2...5 {
                context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
            }
        }
        
        // Hair
        context.setFillColor(UIColor.black.cgColor)
        for x in 5...10 {
            for y in 1...2 {
                context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
            }
        }
        
        // Eyes
        context.setFillColor(UIColor.black.cgColor)
        context.fill(CGRect(x: 6 * pixelSize, y: 4 * pixelSize, width: pixelSize, height: pixelSize))
        context.fill(CGRect(x: 9 * pixelSize, y: 4 * pixelSize, width: pixelSize, height: pixelSize))
        
        // Legs
        context.setFillColor(UIColor.brown.cgColor)
        for x in 5...6 {
            for y in 13...15 {
                context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
            }
        }
        for x in 9...10 {
            for y in 13...15 {
                context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
            }
        }
        
        // Arms
        context.setFillColor(UIColor.blue.cgColor)
        for x in 2...4 {
            for y in 7...9 {
                context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
            }
        }
        for x in 11...13 {
            for y in 7...9 {
                context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
            }
        }
        
        guard let image = UIGraphicsGetImageFromCurrentImageContext() else {
            UIGraphicsEndImageContext()
            return SKTexture()
        }
        
        UIGraphicsEndImageContext()
        
        return SKTexture(image: image)
    }
    
    // MARK: - Monster Sprites
    
    static func createMonsterSprite(type: String) -> SKSpriteNode {
        let texture = createMonsterTexture(type: type)
        let sprite = SKSpriteNode(texture: texture)
        sprite.size = CGSize(width: 32, height: 32)
        return sprite
    }
    
    private static func createMonsterTexture(type: String) -> SKTexture {
        let size = CGSize(width: 16, height: 16)
        UIGraphicsBeginImageContext(size)
        
        guard let context = UIGraphicsGetCurrentContext() else {
            UIGraphicsEndImageContext()
            return SKTexture()
        }
        
        let pixelSize: CGFloat = 1.0
        
        switch type {
        case "野狼":
            // Wolf monster
            context.setFillColor(UIColor.gray.cgColor)
            // Body
            for x in 3...12 {
                for y in 6...10 {
                    context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
                }
            }
            // Head
            for x in 2...5 {
                for y in 3...6 {
                    context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
                }
            }
            // Eyes
            context.setFillColor(UIColor.red.cgColor)
            context.fill(CGRect(x: 3 * pixelSize, y: 5 * pixelSize, width: pixelSize, height: pixelSize))
            // Legs
            context.setFillColor(UIColor.darkGray.cgColor)
            for x in 4...5 {
                for y in 11...14 {
                    context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
                }
            }
            for x in 9...10 {
                for y in 11...14 {
                    context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
                }
            }
            
        case "毒蛇":
            // Snake monster
            context.setFillColor(UIColor.green.cgColor)
            // Body
            for x in 4...11 {
                for y in 8...10 {
                    context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
                }
            }
            // Head
            for x in 2...5 {
                for y in 5...8 {
                    context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
                }
            }
            // Eyes
            context.setFillColor(UIColor.red.cgColor)
            context.fill(CGRect(x: 3 * pixelSize, y: 7 * pixelSize, width: pixelSize, height: pixelSize))
            // Tongue
            context.setFillColor(UIColor.red.cgColor)
            context.fill(CGRect(x: 1 * pixelSize, y: 6 * pixelSize, width: pixelSize, height: pixelSize))
            
        case "黑熊":
            // Bear monster
            context.setFillColor(UIColor.brown.cgColor)
            // Body
            for x in 3...12 {
                for y in 5...11 {
                    context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
                }
            }
            // Head
            for x in 2...6 {
                for y in 2...6 {
                    context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
                }
            }
            // Eyes
            context.setFillColor(UIColor.black.cgColor)
            context.fill(CGRect(x: 3 * pixelSize, y: 4 * pixelSize, width: pixelSize, height: pixelSize))
            context.fill(CGRect(x: 5 * pixelSize, y: 4 * pixelSize, width: pixelSize, height: pixelSize))
            // Legs
            context.setFillColor(UIColor.darkGray.cgColor)
            for x in 4...5 {
                for y in 12...14 {
                    context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
                }
            }
            for x in 9...10 {
                for y in 12...14 {
                    context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
                }
            }
            
        default:
            // Default monster (red blob)
            context.setFillColor(UIColor.red.cgColor)
            for x in 4...11 {
                for y in 4...11 {
                    context.fill(CGRect(x: CGFloat(x) * pixelSize, y: CGFloat(y) * pixelSize, width: pixelSize, height: pixelSize))
                }
            }
            // Eyes
            context.setFillColor(UIColor.white.cgColor)
            context.fill(CGRect(x: 6 * pixelSize, y: 8 * pixelSize, width: pixelSize, height: pixelSize))
            context.fill(CGRect(x: 9 * pixelSize, y: 8 * pixelSize, width: pixelSize, height: pixelSize))
        }
        
        guard let image = UIGraphicsGetImageFromCurrentImageContext() else {
            UIGraphicsEndImageContext()
            return SKTexture()
        }
        
        UIGraphicsEndImageContext()
        
        return SKTexture(image: image)
    }
    
    // MARK: - UI Elements
    
    static func createButtonSprite(text: String, color: UIColor) -> SKSpriteNode {
        let texture = createButtonTexture(text: text, color: color)
        let sprite = SKSpriteNode(texture: texture)
        sprite.size = CGSize(width: 100, height: 40)
        return sprite
    }
    
    private static func createButtonTexture(text: String, color: UIColor) -> SKTexture {
        let size = CGSize(width: 100, height: 40)
        UIGraphicsBeginImageContext(size)
        
        guard let context = UIGraphicsGetCurrentContext() else {
            UIGraphicsEndImageContext()
            return SKTexture()
        }
        
        // Draw button background
        context.setFillColor(color.cgColor)
        context.fill(CGRect(x: 0, y: 0, width: 100, height: 40))
        
        // Draw border
        context.setStrokeColor(UIColor.white.cgColor)
        context.setLineWidth(2.0)
        context.stroke(CGRect(x: 1, y: 1, width: 98, height: 38))
        
        // Draw text
        let textAttributes: [NSAttributedString.Key: Any] = [
            .font: UIFont(name: "Courier", size: 16) ?? UIFont.systemFont(ofSize: 16),
            .foregroundColor: UIColor.white
        ]
        
        let textSize = text.size(withAttributes: textAttributes)
        let textRect = CGRect(x: (100 - textSize.width) / 2, y: (40 - textSize.height) / 2, width: textSize.width, height: textSize.height)
        
        text.draw(in: textRect, withAttributes: textAttributes)
        
        guard let image = UIGraphicsGetImageFromCurrentImageContext() else {
            UIGraphicsEndImageContext()
            return SKTexture()
        }
        
        UIGraphicsEndImageContext()
        
        return SKTexture(image: image)
    }
    
    // MARK: - Background Elements
    
    static func createBackgroundTexture(for area: String) -> SKTexture {
        let size = CGSize(width: 320, height: 480)
        UIGraphicsBeginImageContext(size)
        
        guard let context = UIGraphicsGetCurrentContext() else {
            UIGraphicsEndImageContext()
            return SKTexture()
        }
        
        switch area {
        case "幽暗森林":
            // Dark forest background
            context.setFillColor(UIColor(red: 0.1, green: 0.3, blue: 0.1, alpha: 1.0).cgColor)
            context.fill(CGRect(x: 0, y: 0, width: 320, height: 480))
            
            // Trees
            context.setFillColor(UIColor(red: 0.2, green: 0.1, blue: 0.0, alpha: 1.0).cgColor)
            for _ in 0..<10 {
                let x = CGFloat.random(in: 0...320)
                let y = CGFloat.random(in: 100...400)
                context.fill(CGRect(x: x, y: y, width: 20, height: 60))
                context.setFillColor(UIColor(red: 0.0, green: 0.4, blue: 0.0, alpha: 1.0).cgColor)
                context.fill(CGRect(x: x - 15, y: y + 20, width: 50, height: 40))
                context.setFillColor(UIColor(red: 0.2, green: 0.1, blue: 0.0, alpha: 1.0).cgColor)
            }
            
        case "神秘洞府":
            // Cave background
            context.setFillColor(UIColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 1.0).cgColor)
            context.fill(CGRect(x: 0, y: 0, width: 320, height: 480))
            
            // Stalactites
            context.setFillColor(UIColor(red: 0.4, green: 0.4, blue: 0.4, alpha: 1.0).cgColor)
            for _ in 0..<8 {
                let x = CGFloat.random(in: 0...320)
                let height = CGFloat.random(in: 30...80)
                context.fill(CGRect(x: x, y: 480 - height, width: 10, height: height))
            }
            
        default:
            // Default background
            context.setFillColor(UIColor(red: 0.2, green: 0.2, blue: 0.3, alpha: 1.0).cgColor)
            context.fill(CGRect(x: 0, y: 0, width: 320, height: 480))
        }
        
        guard let image = UIGraphicsGetImageFromCurrentImageContext() else {
            UIGraphicsEndImageContext()
            return SKTexture()
        }
        
        UIGraphicsEndImageContext()
        
        return SKTexture(image: image)
    }
}