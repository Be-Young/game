import Foundation

class PerformanceMonitor {
    
    // MARK: - Singleton
    
    static let shared = PerformanceMonitor()
    
    // MARK: - Properties
    
    private var frameCount: Int = 0
    private var lastFPSUpdate: Date = Date()
    private var currentFPS: Double = 0
    
    private var memoryUsage: UInt64 = 0
    private var cpuUsage: Double = 0
    
    private var isMonitoring: Bool = false
    private var monitoringTimer: Timer?
    
    // MARK: - Initialization
    
    private init() {}
    
    // MARK: - Monitoring Control
    
    func startMonitoring() {
        guard !isMonitoring else { return }
        
        isMonitoring = true
        frameCount = 0
        lastFPSUpdate = Date()
        
        monitoringTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.updateMetrics()
        }
        
        print("Performance monitoring started")
    }
    
    func stopMonitoring() {
        isMonitoring = false
        monitoringTimer?.invalidate()
        monitoringTimer = nil
        
        print("Performance monitoring stopped")
    }
    
    // MARK: - Frame Counting
    
    func frameRendered() {
        frameCount += 1
    }
    
    // MARK: - Metrics Update
    
    private func updateMetrics() {
        let now = Date()
        let elapsed = now.timeIntervalSince(lastFPSUpdate)
        
        if elapsed >= 1.0 {
            currentFPS = Double(frameCount) / elapsed
            frameCount = 0
            lastFPSUpdate = now
        }
        
        updateMemoryUsage()
        updateCPUUsage()
        
        // Log metrics if needed
        #if DEBUG
        logMetrics()
        #endif
    }
    
    private func updateMemoryUsage() {
        var info = mach_task_basic_info()
        var count = mach_msg_type_number_t(MemoryLayout<mach_task_basic_info>.size) / 4
        
        let result: kern_return_t = withUnsafeMutablePointer(to: &info) {
            $0.withMemoryRebound(to: integer_t.self, capacity: 1) {
                task_info(mach_task_self_, task_flavor_t(MACH_TASK_BASIC_INFO), $0, &count)
            }
        }
        
        if result == KERN_SUCCESS {
            memoryUsage = info.resident_size
        }
    }
    
    private func updateCPUUsage() {
        var info = proc_taskinfo()
        var count = Int32(MemoryLayout<proc_taskinfo>.size) / Int32(MemoryLayout<Int32>.size)
        
        let result = proc_pidinfo(getpid(), PROC_PIDTASKINFO, 0, &info, count)
        
        if result == count {
            cpuUsage = Double(info.pti_total_user + info.pti_total_system) / 1_000_000_000.0
        }
    }
    
    // MARK: - Metrics Access
    
    func getCurrentFPS() -> Double {
        return currentFPS
    }
    
    func getMemoryUsage() -> UInt64 {
        return memoryUsage
    }
    
    func getMemoryUsageMB() -> Double {
        return Double(memoryUsage) / 1024.0 / 1024.0
    }
    
    func getCPUUsage() -> Double {
        return cpuUsage
    }
    
    // MARK: - Logging
    
    private func logMetrics() {
        let fps = String(format: "%.1f", currentFPS)
        let memory = String(format: "%.2f", getMemoryUsageMB())
        let cpu = String(format: "%.1f", cpuUsage * 100)
        
        print("Performance - FPS: \(fps), Memory: \(memory)MB, CPU: \(cpu)%")
    }
    
    // MARK: - Performance Analysis
    
    func analyzePerformance() -> PerformanceAnalysis {
        let fpsScore: PerformanceScore
        if currentFPS >= 55 {
            fpsScore = .excellent
        } else if currentFPS >= 45 {
            fpsScore = .good
        } else if currentFPS >= 30 {
            fpsScore = .fair
        } else {
            fpsScore = .poor
        }
        
        let memoryScore: PerformanceScore
        let memoryMB = getMemoryUsageMB()
        if memoryMB < 100 {
            memoryScore = .excellent
        } else if memoryMB < 200 {
            memoryScore = .good
        } else if memoryMB < 500 {
            memoryScore = .fair
        } else {
            memoryScore = .poor
        }
        
        let cpuScore: PerformanceScore
        let cpuPercent = cpuUsage * 100
        if cpuPercent < 30 {
            cpuScore = .excellent
        } else if cpuPercent < 60 {
            cpuScore = .good
        } else if cpuPercent < 80 {
            cpuScore = .fair
        } else {
            cpuScore = .poor
        }
        
        return PerformanceAnalysis(
            fps: fpsScore,
            memory: memoryScore,
            cpu: cpuScore,
            fpsValue: currentFPS,
            memoryValue: memoryMB,
            cpuValue: cpuPercent
        )
    }
}

// MARK: - Performance Score

enum PerformanceScore {
    case excellent
    case good
    case fair
    case poor
    
    var description: String {
        switch self {
        case .excellent:
            return "优秀"
        case .good:
            return "良好"
        case .fair:
            return "一般"
        case .poor:
            return "较差"
        }
    }
}

// MARK: - Performance Analysis

struct PerformanceAnalysis {
    let fps: PerformanceScore
    let memory: PerformanceScore
    let cpu: PerformanceScore
    
    let fpsValue: Double
    let memoryValue: Double
    let cpuValue: Double
    
    var overallScore: PerformanceScore {
        let scores = [fps, memory, cpu]
        let excellentCount = scores.filter { $0 == .excellent }.count
        let goodCount = scores.filter { $0 == .good }.count
        let fairCount = scores.filter { $0 == .fair }.count
        
        if excellentCount >= 2 {
            return .excellent
        } else if excellentCount + goodCount >= 2 {
            return .good
        } else if fairCount >= 2 {
            return .fair
        } else {
            return .poor
        }
    }
    
    var summary: String {
        return """
        性能分析:
        - 帧率: \(fps.description) (\(String(format: "%.1f", fpsValue)) FPS)
        - 内存: \(memory.description) (\(String(format: "%.2f", memoryValue)) MB)
        - CPU: \(cpu.description) (\(String(format: "%.1f", cpuValue))%)
        - 总体评价: \(overallScore.description)
        """
    }
}