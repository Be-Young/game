import Foundation

class AIManager {
    
    // MARK: - Singleton
    
    static let shared = AIManager()
    
    // MARK: - Properties
    
    private var aiStates: [String: AIState] = [:]
    private var aiBehaviors: [String: AIBehavior] = [:]
    
    // MARK: - Initialization
    
    private init() {
        setupAIBehaviors()
    }
    
    // MARK: - AI State
    
    struct AIState {
        var currentState: AIStateType
        var previousState: AIStateType
        var stateTime: TimeInterval
        var target: String?
        var health: Int
        var maxHealth: Int
        var position: CGPoint
        var velocity: CGPoint
        
        enum AIStateType {
            case idle
            case patrol
            case chase
            case attack
            case flee
            case dead
            case stunned
        }
    }
    
    // MARK: - AI Behavior
    
    struct AIBehavior {
        let id: String
        let name: String
        let aggression: Double // 0.0 to 1.0
        let intelligence: Double // 0.0 to 1.0
        let speed: Double
        let attackRange: Double
        let detectionRange: Double
        let fleeThreshold: Double // Health percentage to flee
        
        func shouldChase(distance: Double, healthPercentage: Double) -> Bool {
            return distance < detectionRange && healthPercentage > fleeThreshold
        }
        
        func shouldAttack(distance: Double) -> Bool {
            return distance < attackRange
        }
        
        func shouldFlee(healthPercentage: Double) -> Bool {
            return healthPercentage < fleeThreshold
        }
    }
    
    // MARK: - Setup
    
    private func setupAIBehaviors() {
        // Forest monsters
        aiBehaviors["野狼"] = AIBehavior(
            id: "wolf",
            name: "野狼",
            aggression: 0.7,
            intelligence: 0.3,
            speed: 1.5,
            attackRange: 50,
            detectionRange: 200,
            fleeThreshold: 0.2
        )
        
        aiBehaviors["毒蛇"] = AIBehavior(
            id: "snake",
            name: "毒蛇",
            aggression: 0.8,
            intelligence: 0.4,
            speed: 1.2,
            attackRange: 40,
            detectionRange: 150,
            fleeThreshold: 0.3
        )
        
        aiBehaviors["黑熊"] = AIBehavior(
            id: "bear",
            name: "黑熊",
            aggression: 0.6,
            intelligence: 0.2,
            speed: 0.8,
            attackRange: 60,
            detectionRange: 180,
            fleeThreshold: 0.1
        )
        
        aiBehaviors["树妖"] = AIBehavior(
            id: "tree_spirit",
            name: "树妖",
            aggression: 0.5,
            intelligence: 0.5,
            speed: 0.5,
            attackRange: 100,
            detectionRange: 250,
            fleeThreshold: 0.0 // Never flees
        )
        
        // Cave monsters
        aiBehaviors["蝙蝠"] = AIBehavior(
            id: "bat",
            name: "蝙蝠",
            aggression: 0.9,
            intelligence: 0.2,
            speed: 2.0,
            attackRange: 30,
            detectionRange: 120,
            fleeThreshold: 0.4
        )
        
        aiBehaviors["石巨人"] = AIBehavior(
            id: "golem",
            name: "石巨人",
            aggression: 0.4,
            intelligence: 0.1,
            speed: 0.3,
            attackRange: 80,
            detectionRange: 200,
            fleeThreshold: 0.0 // Never flees
        )
        
        // Mountain monsters
        aiBehaviors["仙鹤"] = AIBehavior(
            id: "crane",
            name: "仙鹤",
            aggression: 0.3,
            intelligence: 0.7,
            speed: 1.8,
            attackRange: 70,
            detectionRange: 300,
            fleeThreshold: 0.5
        )
        
        aiBehaviors["凤凰"] = AIBehavior(
            id: "phoenix",
            name: "凤凰",
            aggression: 0.6,
            intelligence: 0.8,
            speed: 1.5,
            attackRange: 120,
            detectionRange: 350,
            fleeThreshold: 0.0 // Never flees
        )
        
        // Heaven monsters
        aiBehaviors["天兵"] = AIBehavior(
            id: "soldier",
            name: "天兵",
            aggression: 0.8,
            intelligence: 0.6,
            speed: 1.2,
            attackRange: 90,
            detectionRange: 250,
            fleeThreshold: 0.1
        )
        
        aiBehaviors["龙王"] = AIBehavior(
            id: "dragon_king",
            name: "龙王",
            aggression: 0.9,
            intelligence: 0.9,
            speed: 1.0,
            attackRange: 150,
            detectionRange: 400,
            fleeThreshold: 0.0 // Never flees
        )
    }
    
    // MARK: - AI State Management
    
    func createAIState(for monsterName: String, health: Int, maxHealth: Int, position: CGPoint) -> AIState {
        return AIState(
            currentState: .idle,
            previousState: .idle,
            stateTime: 0,
            target: nil,
            health: health,
            maxHealth: maxHealth,
            position: position,
            velocity: CGPoint.zero
        )
    }
    
    func updateAIState(monsterName: String, state: inout AIState, playerPosition: CGPoint, deltaTime: TimeInterval) {
        guard let behavior = aiBehaviors[monsterName] else {
            return
        }
        
        let distance = calculateDistance(from: state.position, to: playerPosition)
        let healthPercentage = Double(state.health) / Double(state.maxHealth)
        
        // Update state time
        state.stateTime += deltaTime
        
        // State machine logic
        switch state.currentState {
        case .idle:
            updateIdleState(state: &state, behavior: behavior, distance: distance, healthPercentage: healthPercentage)
        case .patrol:
            updatePatrolState(state: &state, behavior: behavior, distance: distance, healthPercentage: healthPercentage)
        case .chase:
            updateChaseState(state: &state, behavior: behavior, distance: distance, healthPercentage: healthPercentage, playerPosition: playerPosition)
        case .attack:
            updateAttackState(state: &state, behavior: behavior, distance: distance, healthPercentage: healthPercentage)
        case .flee:
            updateFleeState(state: &state, behavior: behavior, distance: distance, healthPercentage: healthPercentage, playerPosition: playerPosition)
        case .dead:
            // Do nothing
            break
        case .stunned:
            updateStunnedState(state: &state, deltaTime: deltaTime)
        }
    }
    
    // MARK: - State Updates
    
    private func updateIdleState(state: inout AIState, behavior: AIBehavior, distance: Double, healthPercentage: Double) {
        if behavior.shouldChase(distance: distance, healthPercentage: healthPercentage) {
            changeState(state: &state, newState: .chase)
        } else if state.stateTime > 3.0 { // Idle for 3 seconds then patrol
            changeState(state: &state, newState: .patrol)
        }
    }
    
    private func updatePatrolState(state: inout AIState, behavior: AIBehavior, distance: Double, healthPercentage: Double) {
        if behavior.shouldChase(distance: distance, healthPercentage: healthPercentage) {
            changeState(state: &state, newState: .chase)
        } else if state.stateTime > 5.0 { // Patrol for 5 seconds then idle
            changeState(state: &state, newState: .idle)
        }
    }
    
    private func updateChaseState(state: inout AIState, behavior: AIBehavior, distance: Double, healthPercentage: Double, playerPosition: CGPoint) {
        if behavior.shouldFlee(healthPercentage: healthPercentage) {
            changeState(state: &state, newState: .flee)
        } else if behavior.shouldAttack(distance: distance) {
            changeState(state: &state, newState: .attack)
        } else {
            // Move towards player
            let direction = calculateDirection(from: state.position, to: playerPosition)
            state.velocity = CGPoint(x: direction.x * CGFloat(behavior.speed), y: direction.y * CGFloat(behavior.speed))
            state.position.x += state.velocity.x
            state.position.y += state.velocity.y
        }
    }
    
    private func updateAttackState(state: inout AIState, behavior: AIBehavior, distance: Double, healthPercentage: Double) {
        if behavior.shouldFlee(healthPercentage: healthPercentage) {
            changeState(state: &state, newState: .flee)
        } else if !behavior.shouldAttack(distance: distance) {
            changeState(state: &state, newState: .chase)
        } else {
            // Attack logic would go here
            // For now, just stay in attack state
        }
    }
    
    private func updateFleeState(state: inout AIState, behavior: AIBehavior, distance: Double, healthPercentage: Double, playerPosition: CGPoint) {
        if !behavior.shouldFlee(healthPercentage: healthPercentage) {
            changeState(state: &state, newState: .chase)
        } else {
            // Move away from player
            let direction = calculateDirection(from: playerPosition, to: state.position)
            state.velocity = CGPoint(x: direction.x * CGFloat(behavior.speed), y: direction.y * CGFloat(behavior.speed))
            state.position.x += state.velocity.x
            state.position.y += state.velocity.y
        }
    }
    
    private func updateStunnedState(state: inout AIState, deltaTime: TimeInterval) {
        if state.stateTime > 2.0 { // Stunned for 2 seconds
            changeState(state: &state, newState: .idle)
        }
    }
    
    // MARK: - State Changes
    
    private func changeState(state: inout AIState, newState: AIState.AIStateType) {
        state.previousState = state.currentState
        state.currentState = newState
        state.stateTime = 0
    }
    
    // MARK: - Utility Methods
    
    private func calculateDistance(from: CGPoint, to: CGPoint) -> Double {
        let dx = to.x - from.x
        let dy = to.y - from.y
        return sqrt(Double(dx * dx + dy * dy))
    }
    
    private func calculateDirection(from: CGPoint, to: CGPoint) -> CGPoint {
        let dx = to.x - from.x
        let dy = to.y - from.y
        let distance = sqrt(dx * dx + dy * dy)
        
        guard distance > 0 else {
            return CGPoint.zero
        }
        
        return CGPoint(x: dx / distance, y: dy / distance)
    }
    
    // MARK: - AI Behavior Queries
    
    func getBehavior(for monsterName: String) -> AIBehavior? {
        return aiBehaviors[monsterName]
    }
    
    func getAggression(for monsterName: String) -> Double {
        return aiBehaviors[monsterName]?.aggression ?? 0.5
    }
    
    func getIntelligence(for monsterName: String) -> Double {
        return aiBehaviors[monsterName]?.intelligence ?? 0.5
    }
    
    func getSpeed(for monsterName: String) -> Double {
        return aiBehaviors[monsterName]?.speed ?? 1.0
    }
    
    // MARK: - AI Decision Making
    
    func makeDecision(monsterName: String, state: AIState, playerPosition: CGPoint) -> AIDecision {
        guard let behavior = aiBehaviors[monsterName] else {
            return .idle
        }
        
        let distance = calculateDistance(from: state.position, to: playerPosition)
        let healthPercentage = Double(state.health) / Double(state.maxHealth)
        
        if behavior.shouldFlee(healthPercentage: healthPercentage) {
            return .flee
        } else if behavior.shouldAttack(distance: distance) {
            return .attack
        } else if behavior.shouldChase(distance: distance, healthPercentage: healthPercentage) {
            return .chase
        } else {
            return .patrol
        }
    }
    
    // MARK: - AI Learning (Simplified)
    
    private var learningData: [String: [String: Double]] = [:]
    
    func recordInteraction(monsterName: String, action: String, outcome: Double) {
        if learningData[monsterName] == nil {
            learningData[monsterName] = [:]
        }
        
        learningData[monsterName]?[action] = outcome
    }
    
    func getLearnedBehavior(monsterName: String) -> [String: Double]? {
        return learningData[monsterName]
    }
}

// MARK: - AI Decision

enum AIDecision {
    case idle
    case patrol
    case chase
    case attack
    case flee
    case useSkill(skillName: String)
    case callForHelp
}

// MARK: - AI Manager Extension for Game Integration

extension AIManager {
    
    func updateMonsterAI(monster: Monster, playerPosition: CGPoint, deltaTime: TimeInterval) {
        // This would be called from the game loop
        // For now, we'll just print debug info
        #if DEBUG
        let decision = makeDecision(monsterName: monster.name, state: createAIState(for: monster.name, health: monster.health, maxHealth: monster.maxHealth, position: CGPoint.zero), playerPosition: playerPosition)
        
        switch decision {
        case .idle:
            print("\(monster.name) is idle")
        case .patrol:
            print("\(monster.name) is patrolling")
        case .chase:
            print("\(monster.name) is chasing")
        case .attack:
            print("\(monster.name) is attacking")
        case .flee:
            print("\(monster.name) is fleeing")
        case .useSkill(let skillName):
            print("\(monster.name) is using \(skillName)")
        case .callForHelp:
            print("\(monster.name) is calling for help")
        }
        #endif
    }
}

// MARK: - AI Behavior Customization

class AIBehaviorCustomizer {
    
    static func customizeBehavior(for monsterName: String, aggression: Double? = nil, intelligence: Double? = nil, speed: Double? = nil) {
        // This would allow runtime customization of AI behaviors
        // For now, we'll just print debug info
        print("Customizing behavior for \(monsterName)")
    }
    
    static func resetBehavior(for monsterName: String) {
        // Reset to default behavior
        print("Resetting behavior for \(monsterName)")
    }
}