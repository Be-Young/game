import AVFoundation

class SoundManager {
    
    // MARK: - Singleton
    
    static let shared = SoundManager()
    
    // MARK: - Properties
    
    private var backgroundMusicPlayer: AVAudioPlayer?
    private var soundEffectPlayers: [String: AVAudioPlayer] = [:]
    
    // MARK: - Initialization
    
    private init() {
        setupAudioSession()
    }
    
    // MARK: - Setup
    
    private func setupAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Failed to set up audio session: \(error)")
        }
    }
    
    // MARK: - Background Music
    
    func playBackgroundMusic(filename: String) {
        guard let url = Bundle.main.url(forResource: filename, withExtension: "mp3") else {
            print("Background music file not found: \(filename)")
            return
        }
        
        do {
            backgroundMusicPlayer = try AVAudioPlayer(contentsOf: url)
            backgroundMusicPlayer?.numberOfLoops = -1 // Loop indefinitely
            backgroundMusicPlayer?.volume = 0.3 // Lower volume for background music
            backgroundMusicPlayer?.play()
        } catch {
            print("Failed to play background music: \(error)")
        }
    }
    
    func stopBackgroundMusic() {
        backgroundMusicPlayer?.stop()
    }
    
    func pauseBackgroundMusic() {
        backgroundMusicPlayer?.pause()
    }
    
    func resumeBackgroundMusic() {
        backgroundMusicPlayer?.play()
    }
    
    // MARK: - Sound Effects
    
    func playSoundEffect(filename: String) {
        // Check if we already have this sound effect loaded
        if let player = soundEffectPlayers[filename] {
            player.currentTime = 0
            player.play()
            return
        }
        
        guard let url = Bundle.main.url(forResource: filename, withExtension: "wav") else {
            print("Sound effect file not found: \(filename)")
            return
        }
        
        do {
            let player = try AVAudioPlayer(contentsOf: url)
            player.volume = 0.5
            soundEffectPlayers[filename] = player
            player.play()
        } catch {
            print("Failed to play sound effect: \(error)")
        }
    }
    
    // MARK: - Game Specific Sounds
    
    func playAttackSound() {
        playSoundEffect(filename: "attack")
    }
    
    func playDefeatSound() {
        playSoundEffect(filename: "defeat")
    }
    
    func playVictorySound() {
        playSoundEffect(filename: "victory")
    }
    
    func playLevelUpSound() {
        playSoundEffect(filename: "levelup")
    }
    
    func playCultivationSound() {
        playSoundEffect(filename: "cultivation")
    }
    
    // MARK: - Volume Control
    
    func setBackgroundMusicVolume(_ volume: Float) {
        backgroundMusicPlayer?.volume = volume
    }
    
    func setSoundEffectVolume(_ volume: Float) {
        for player in soundEffectPlayers.values {
            player.volume = volume
        }
    }
    
    // MARK: - Cleanup
    
    func cleanup() {
        backgroundMusicPlayer?.stop()
        backgroundMusicPlayer = nil
        
        for player in soundEffectPlayers.values {
            player.stop()
        }
        soundEffectPlayers.removeAll()
    }
}