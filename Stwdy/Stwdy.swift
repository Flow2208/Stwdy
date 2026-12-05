//
//  Stwdy.swift
//  Stwdy — Liquid-Glass Productivity Suite for macOS 14+
//

import SwiftUI
import AppKit
import Observation
import UniformTypeIdentifiers
import UserNotifications
import AVFoundation
import AVKit

// MARK: - Preference Keys

enum Pref {
    static let fogDensity = "stwdy.fogDensity"
    static let fogIsDark = "stwdy.fogIsDark"

    // Per-workspace background treatment. The mode name is part of each key,
    // so Home, Focus, and Ambient can be tuned independently.
    static func workspaceFogDensity(_ mode: String) -> String { "stwdy.\(mode).fogDensity" }
    static func workspaceFogIsDark(_ mode: String) -> String { "stwdy.\(mode).fogIsDark" }
    static func backgroundBlurStyle(_ mode: String) -> String { "stwdy.\(mode).backgroundBlurStyle" }
    static func backgroundBlurAmount(_ mode: String) -> String { "stwdy.\(mode).backgroundBlurAmount" }
    static func backgroundBlurFocus(_ mode: String) -> String { "stwdy.\(mode).backgroundBlurFocus" }
    static func backgroundBlurFocusX(_ mode: String) -> String { "stwdy.\(mode).backgroundBlurFocusX" }
    static func backgroundBlurFocusSize(_ mode: String) -> String { "stwdy.\(mode).backgroundBlurFocusSize" }
    static func backgroundBrightness(_ mode: String) -> String { "stwdy.\(mode).backgroundBrightness" }
    static func backgroundSaturation(_ mode: String) -> String { "stwdy.\(mode).backgroundSaturation" }
    static func backgroundContrast(_ mode: String) -> String { "stwdy.\(mode).backgroundContrast" }
    static func backgroundVignette(_ mode: String) -> String { "stwdy.\(mode).backgroundVignette" }
    static func backgroundOpacity(_ mode: String) -> String { "stwdy.\(mode).backgroundOpacity" }

    static let homeWallpaperPath = "stwdy.home.wallpaperPath"
    static let focusWallpaperPath = "stwdy.focus.wallpaperPath"
    static let ambientWallpaperPath = "stwdy.ambient.wallpaperPath"

    static let quoteInterval = "stwdy.quoteInterval"
    static let quoteIntervalUnit = "stwdy.quoteIntervalUnit"
    static let clockUses24Hour = "stwdy.clockUses24Hour"
    
    // Home Experience
    static let homeShowRing = "stwdy.home.showRing"
    static let homeShowQuote = "stwdy.home.showQuote"
    static let homeShowClock = "stwdy.home.showClock"
    static let homeGreetingText = "stwdy.home.greetingText"
    static let homeRingScale = "stwdy.home.ringScale"

    // Focus Experience
    static let focusShowIntention = "stwdy.focus.showIntention"
    static let focusShowSmartBreaks = "stwdy.focus.showSmartBreaks"
    static let focusShowQuickAdjustments = "stwdy.focus.showQuickAdjustments"
    static let focusShowTaskPill = "stwdy.focus.showTaskPill"
    static let focusShowProgressBar = "stwdy.focus.showProgressBar"
    static let focusShowRoundDots = "stwdy.focus.showRoundDots"
    static let focusShowModePicker = "stwdy.focus.showModePicker"
    static let focusShowPresetMenu = "stwdy.focus.showPresetMenu"

    // Timer Colors
    static let focusTintHue = "stwdy.focusTintHue"
    static let focusTintBrightness = "stwdy.focusTintBrightness"
    static let focusTintSaturation = "stwdy.focusTintSaturation"
    static let shortBreakTintHue = "stwdy.shortBreakTintHue"
    static let shortBreakTintBrightness = "stwdy.shortBreakTintBrightness"
    static let shortBreakTintSaturation = "stwdy.shortBreakTintSaturation"
    static let longBreakTintHue = "stwdy.longBreakTintHue"
    static let longBreakTintBrightness = "stwdy.longBreakTintBrightness"
    static let longBreakTintSaturation = "stwdy.longBreakTintSaturation"

    // Focus workspace presentation controls
    static let focusDisplayStyle = "stwdy.focus.displayStyle"
    static let focusAlignment = "stwdy.focus.alignment"
    static let focusWidgetScale = "stwdy.focus.widgetScale"
    static let focusWidgetOpacity = "stwdy.focus.widgetOpacity"
    static let focusShowCaption = "stwdy.focus.showCaption"
    static let focusShowElapsed = "stwdy.focus.showElapsed"
    static let focusShowControls = "stwdy.focus.showControls"
    static let focusShowResetButton = "stwdy.focus.showResetButton"
    static let focusShowSkipButton = "stwdy.focus.showSkipButton"
    
    // Mini Widget Settings
    static let miniTimerShowMode = "stwdy.miniTimer.showMode"
    static let miniTimerShowProgress = "stwdy.miniTimer.showProgress"
    static let miniTimerShowControls = "stwdy.miniTimer.showControls"
    static let miniTimerShowTask = "stwdy.miniTimer.showTask"
    static let miniTimerAlwaysOnTop = "stwdy.miniTimer.alwaysOnTop"
    static let miniTimerScale = "stwdy.miniTimer.scale"
    static let miniTimerOpacity = "stwdy.miniTimer.opacity"
    static let miniTimerShortcut = "stwdy.miniTimerShortcut"

    // Settings Experience
    static let settingsLastSection = "stwdy.settings.lastSection"
    static let settingsLivePreview = "stwdy.settings.livePreview"
    static let settingsPanelOpacity = "stwdy.settings.panelOpacity"

    // Ambient Studio
    static let ambientShowDate = "stwdy.ambient.showDate"
    static let ambientShowSeconds = "stwdy.ambient.showSeconds"
    static let ambientShowGreeting = "stwdy.ambient.showGreeting"
    static let ambientShowQuote = "stwdy.ambient.showQuote"
    static let ambientShowFocusLabel = "stwdy.ambient.showFocusLabel"
    static let ambientClockStyle = "stwdy.ambient.clockStyle"
    static let ambientClockAlignment = "stwdy.ambient.clockAlignment"
    static let ambientClockSize = "stwdy.ambient.clockSize"
    static let ambientWidgetScale = "stwdy.ambient.widgetScale"
    static let ambientWidgetOpacity = "stwdy.ambient.widgetOpacity"
    static let ambientDateStyle = "stwdy.ambient.dateStyle"
    
    static let widgetTextSize = "stwdy.widgetTextSize"
    static let widgetScale = "stwdy.widgetScale"
    static let notepadText = "stwdy.notepadText"
    static let focusMinutes = "stwdy.focusMinutes"
    static let shortBreakMinutes = "stwdy.shortBreakMinutes"
    static let longBreakMinutes = "stwdy.longBreakMinutes"
    static let roundsBeforeLongBreak = "stwdy.roundsBeforeLongBreak"
    static let autoStartNext = "stwdy.autoStartNext"
    static let selectedPreset = "stwdy.selectedPreset"
    static let customPresets = "stwdy.customPresets"
    static let selectedSound = "stwdy.selectedSound"
    static let alertVolume = "stwdy.alertVolume"

    // Typography & Display
    static let clockFontFamily = "stwdy.clockFontFamily"
    static let customFontName = "stwdy.customFontName"
    static let clockFontSize = "stwdy.clockFontSize"
    static let clockFontWeight = "stwdy.clockFontWeight"
    static let headerTextSize = "stwdy.headerTextSize"
    static let dockTextSize = "stwdy.dockTextSize"

    // Glass & Geometry
    static let glassStyle = "stwdy.glassStyle"
    static let timerCornerRadius = "stwdy.timerCornerRadius"
    static let cardPaddingHorizontal = "stwdy.cardPaddingHorizontal"
    static let cardPaddingVertical = "stwdy.cardPaddingVertical"
    static let progressBarThickness = "stwdy.progressBarThickness"
    static let meshAnimationSpeed = "stwdy.meshAnimationSpeed"
    static let meshIntensity = "stwdy.meshIntensity"
    static let meshBrightness = "stwdy.meshBrightness"
    static let borderOpacity = "stwdy.borderOpacity"
    static let borderWidth = "stwdy.borderWidth"

    // Snap & Notifications
    static let gridSize = "stwdy.gridSize"
    static let enableBreakNotifications = "stwdy.enableBreakNotifications"

    // Theme engine
    static let themeMode = "stwdy.themeMode"
    static let paletteStyle = "stwdy.paletteStyle"
    static let accentHue = "stwdy.accentHue"
    static let intensity = "stwdy.intensity"
    static let applyIntensityToBackground = "stwdy.applyIntensityToBackground"
    static let surfaceBrightness = "stwdy.surfaceBrightness"

    // QOL Features
    static let sessionIntention = "stwdy.sessionIntention"
    static let focusScoreGoal = "stwdy.focusScoreGoal"
}

// MARK: - App Entry Point

@main
struct StwdyApp: App {
    @State private var stats: StatsStore
    @State private var timer: TimerModel
    @State private var todos: TodoStore

    init() {
        let statsStore = StatsStore()
        let timerModel = TimerModel(stats: statsStore)
        let todoStore = TodoStore()

        _stats = State(initialValue: statsStore)
        _timer = State(initialValue: timerModel)
        _todos = State(initialValue: todoStore)
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(stats)
                .environment(timer)
                .environment(todos)
                .focusEffectDisabled()
        }
        .windowStyle(.hiddenTitleBar)
        .defaultSize(width: 1240, height: 800)
        .windowResizability(.contentMinSize)

        // Floating Mini Widget
        Window("Mini Timer", id: "miniTimer") {
            MiniTimerView()
                .environment(timer)
                .environment(stats)
                .environment(todos)
                .focusEffectDisabled()
        }
        .windowStyle(.hiddenTitleBar)
        .windowResizability(.contentSize)
        .defaultPosition(.topTrailing)

        MenuBarExtra {
            MenuBarTimerView()
                .environment(timer)
                .environment(todos)
        } label: {
            HStack(spacing: 4) {
                if timer.isRunning {
                    Text(timer.display).monospacedDigit()
                } else {
                    Image(systemName: "timer")
                }
            }
        }
    }
}

// MARK: - Menu Bar View

struct MenuBarTimerView: View {
    @Environment(TimerModel.self) private var timer
    @Environment(TodoStore.self) private var todos
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        VStack(spacing: 16) {
            Text(timer.display)
                .font(.system(size: 42, weight: .light, design: .rounded).monospacedDigit())
                .foregroundStyle(timer.mode.tint)
            
            if let activeTask = todos.items.first(where: { !$0.isDone }) {
                Text(activeTask.title)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            
            HStack(spacing: 16) {
                Button(timer.isRunning ? "Pause" : "Start") {
                    timer.toggle()
                }
                .keyboardShortcut(.space, modifiers: [])
                .buttonStyle(.borderedProminent)
                .tint(timer.mode.tint)
                
                Button("Reset") { timer.reset() }
                .buttonStyle(.bordered)
            }
            
            Divider()
            
            Button("Open Mini Widget") {
                openWindow(id: "miniTimer")
                NSApp.activate(ignoringOtherApps: true)
            }
            .buttonStyle(.plain)
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(20)
        .frame(width: 240)
    }
}

// MARK: - Workspace Modes

enum WorkspaceMode: String, CaseIterable, Identifiable {
    case home, focus, ambient

    var id: String { rawValue }

    var title: String {
        switch self {
        case .home: return "Home"
        case .focus: return "Focus"
        case .ambient: return "Ambient"
        }
    }

    var symbol: String {
        switch self {
        case .home: return "house.fill"
        case .focus: return "timer"
        case .ambient: return "moon.stars.fill"
        }
    }

    var shortcut: KeyEquivalent {
        switch self {
        case .home: return "1"
        case .focus: return "2"
        case .ambient: return "3"
        }
    }

    var shortcutLabel: String {
        switch self {
        case .home: return "1"
        case .focus: return "2"
        case .ambient: return "3"
        }
    }
}

// MARK: - Glass Styles

enum GlassStyle: String, CaseIterable, Identifiable {
    case glassmorphism = "Glassmorphism"
    case frosted = "Frosted Glass"
    case liquid = "Liquid Glass"
    case crystal = "Crystal"

    var id: String { rawValue }

    var material: Material {
        switch self {
        case .glassmorphism: return .ultraThinMaterial
        case .frosted: return .thickMaterial
        case .liquid: return .thinMaterial
        case .crystal: return .ultraThinMaterial
        }
    }

    var shadowRadius: CGFloat {
        switch self {
        case .glassmorphism: return 10
        case .frosted: return 5
        case .liquid: return 20
        case .crystal: return 2
        }
    }

    var borderWidthMultiplier: CGFloat {
        switch self {
        case .glassmorphism: return 1.0
        case .frosted: return 1.5
        case .liquid: return 1.0
        case .crystal: return 2.0
        }
    }
}

// MARK: - Typography & Fonts

enum CustomFontOption: String, CaseIterable, Identifiable {
    case system = "System Default"
    case rounded = "SF Pro Rounded"
    case mono = "SF Pro Monospaced"
    case serif = "Georgia (Serif)"
    case menlo = "Menlo"
    case courier = "Courier New"
    case custom = "Custom System Font"

    var id: String { rawValue }

    func font(size: CGFloat, weight: Font.Weight = .regular) -> Font {
        switch self {
        case .system: return .system(size: size, weight: weight, design: .default)
        case .rounded: return .system(size: size, weight: weight, design: .rounded)
        case .mono: return .system(size: size, weight: weight, design: .monospaced)
        case .serif: return .custom("Georgia", size: size).weight(weight)
        case .menlo: return .custom("Menlo", size: size).weight(weight)
        case .courier: return .custom("Courier New", size: size).weight(weight)
        case .custom:
            let customName = UserDefaults.standard.string(forKey: Pref.customFontName) ?? "Helvetica"
            return .custom(customName.isEmpty ? "Helvetica" : customName, size: size).weight(weight)
        }
    }
}

enum ClockFontWeightOption: String, CaseIterable, Identifiable {
    case ultraLight = "UltraLight"
    case thin = "Thin"
    case light = "Light"
    case regular = "Regular"
    case medium = "Medium"
    case semibold = "Semibold"
    case bold = "Bold"

    var id: String { rawValue }

    var fontWeight: Font.Weight {
        switch self {
        case .ultraLight: return .ultraLight
        case .thin: return .thin
        case .light: return .light
        case .regular: return .regular
        case .medium: return .medium
        case .semibold: return .semibold
        case .bold: return .bold
        }
    }
}

// MARK: - Theme Engine

enum ThemeMode: String, CaseIterable, Identifiable {
    case light, dark, auto

    var id: String { rawValue }

    var title: String {
        switch self {
        case .light: return "Light"
        case .dark: return "Dark"
        case .auto: return "Auto (Dynamic)"
        }
    }
}

struct PaletteSwatch: Identifiable, Equatable, Sendable {
    let name: String
    let hue: Double
    let intensity: Double
    let brightness: Double

    var id: String { name }
}

enum PaletteStyle: String, CaseIterable, Identifiable {
    case neutral, pastel, vibrant, custom

    var id: String { rawValue }

    var title: String {
        switch self {
        case .neutral: return "Neutral"
        case .pastel: return "Pastel"
        case .vibrant: return "Vibrant"
        case .custom: return "Custom"
        }
    }

    var saturationScale: Double {
        switch self {
        case .neutral: return 0.45
        case .pastel: return 0.60
        case .vibrant: return 1.00
        case .custom: return 1.00
        }
    }

    var tintGain: Double {
        switch self {
        case .neutral: return 0.70
        case .pastel: return 0.90
        case .vibrant: return 1.30
        case .custom: return 1.00
        }
    }

    var darkAccentBrightness: Double {
        switch self {
        case .neutral: return 0.85
        case .pastel: return 1.00
        case .vibrant: return 1.00
        case .custom: return 0.95
        }
    }

    var lightAccentBrightness: Double {
        switch self {
        case .neutral: return 0.55
        case .pastel: return 0.85
        case .vibrant: return 0.85
        case .custom: return 0.80
        }
    }

    var presetSwatches: [PaletteSwatch] {
        switch self {
        case .neutral:
            return [
                PaletteSwatch(name: "Slate", hue: 232, intensity: 0.10, brightness: 0.78),
                PaletteSwatch(name: "Graphite", hue: 215, intensity: 0.14, brightness: 0.30),
                PaletteSwatch(name: "Mist", hue: 220, intensity: 0.06, brightness: 0.80),
                PaletteSwatch(name: "Silver", hue: 240, intensity: 0.03, brightness: 0.78),
                PaletteSwatch(name: "Ink", hue: 230, intensity: 0.10, brightness: 0.10)
            ]
        case .pastel:
            return [
                PaletteSwatch(name: "Lilac", hue: 265, intensity: 0.35, brightness: 1.0),
                PaletteSwatch(name: "Sky", hue: 200, intensity: 0.35, brightness: 1.0),
                PaletteSwatch(name: "Mint", hue: 150, intensity: 0.32, brightness: 1.0),
                PaletteSwatch(name: "Peach", hue: 28, intensity: 0.38, brightness: 1.0),
                PaletteSwatch(name: "Blush", hue: 335, intensity: 0.35, brightness: 1.0)
            ]
        case .vibrant:
            return [
                PaletteSwatch(name: "Violet", hue: 265, intensity: 0.85, brightness: 1.0),
                PaletteSwatch(name: "Cobalt", hue: 215, intensity: 0.90, brightness: 1.0),
                PaletteSwatch(name: "Emerald", hue: 160, intensity: 0.95, brightness: 0.90),
                PaletteSwatch(name: "Tangerine", hue: 30, intensity: 0.95, brightness: 1.0),
                PaletteSwatch(name: "Crimson", hue: 345, intensity: 0.90, brightness: 1.0)
            ]
        case .custom:
            return []
        }
    }
}

struct AppTheme: Equatable, Sendable {
    var mode: ThemeMode = .dark
    var palette: PaletteStyle = .neutral
    var hue: Double = 232
    var intensity: Double = 0.73
    var tintsBackground: Bool = true
    var surfaceBrightness: Double = 0.5
    var meshBrightness: Double = 1.0
    var isDark: Bool = true
    var borderOpacity: Double = 0.45
    var borderWidth: Double = 1.0

    static func normalized(_ hue: Double) -> Double {
        let wrapped = hue.truncatingRemainder(dividingBy: 360)
        return wrapped < 0 ? wrapped + 360 : wrapped
    }

    var saturation: Double {
        min(max(intensity * palette.saturationScale, 0), 1)
    }

    var accentBrightness: Double {
        isDark ? palette.darkAccentBrightness : palette.lightAccentBrightness
    }

    var accent: Color {
        color(brightness: accentBrightness)
    }

    var panelTint: Color {
        let opacity = min(0.08 + 0.32 * saturation * palette.tintGain, 0.6)
        return color(brightness: isDark ? 0.55 : 0.95).opacity(opacity)
    }

    var wallpaperTint: Color {
        let opacity = min(0.06 + 0.30 * saturation * palette.tintGain, 0.5)
        return color(brightness: isDark ? 0.55 : 0.90).opacity(opacity)
    }

    var surfaceOverlay: Color {
        let delta = surfaceBrightness - 0.5
        if delta >= 0 {
            return Color.white.opacity(delta * 0.8)
        } else {
            return Color.black.opacity(-delta * 0.8)
        }
    }

    var borderGradient: LinearGradient {
        let colors: [Color] = tintsBackground
            ? [accent.opacity(0.70), Color.white.opacity(0.10), accent.opacity(0.38)]
            : [Color.white.opacity(0.45), Color.white.opacity(0.08), Color.white.opacity(0.25)]
        return LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
    }

    func color(hueOffset: Double = 0, saturation: Double? = nil, brightness: Double) -> Color {
        Color(
            hue: Self.normalized(hue + hueOffset) / 360,
            saturation: min(max(saturation ?? self.saturation, 0), 1),
            brightness: min(max(brightness, 0), 1)
        )
    }
}

private struct AppThemeKey: EnvironmentKey {
    static let defaultValue = AppTheme()
}

extension EnvironmentValues {
    var appTheme: AppTheme {
        get { self[AppThemeKey.self] }
        set { self[AppThemeKey.self] = newValue }
    }
}

// MARK: - Glass Surface & Micro-Interactions

struct GlassSurface<S: InsettableShape>: ViewModifier {
    private let shape: S
    private let material: Material
    private let tintStrength: Double
    private let showsShadow: Bool
    private let surfaceOpacity: Double

    @Environment(\.appTheme) private var theme
    @AppStorage(Pref.glassStyle) private var glassStyleRaw = GlassStyle.glassmorphism.rawValue

    private var style: GlassStyle { GlassStyle(rawValue: glassStyleRaw) ?? .glassmorphism }

    init(shape: S, material: Material, tintStrength: Double, showsShadow: Bool, surfaceOpacity: Double = 1) {
        self.shape = shape
        self.material = material
        self.tintStrength = tintStrength
        self.showsShadow = showsShadow
        self.surfaceOpacity = min(max(surfaceOpacity, 0), 1)
    }

    func body(content: Content) -> some View {
        content
            .background {
                ZStack {
                    if style == .crystal {
                        shape.fill(Color.clear)
                    } else {
                        shape.fill(style.material)
                    }
                    
                    if theme.tintsBackground && style != .crystal {
                        shape.fill(theme.panelTint.opacity(style == .liquid ? tintStrength * 0.7 : tintStrength))
                    }
                    
                    if style != .crystal {
                        shape.fill(theme.surfaceOverlay)
                    } else {
                        shape.fill(theme.isDark ? Color.black.opacity(0.3) : Color.white.opacity(0.3))
                    }
                }
                .opacity(surfaceOpacity)
            }
            .overlay {
                if style == .crystal {
                    shape.strokeBorder(
                        LinearGradient(colors: [.white.opacity(0.9), .white.opacity(0.3), .white.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing),
                        lineWidth: 2.5
                    )
                } else {
                    shape.strokeBorder(theme.borderGradient, lineWidth: CGFloat(theme.borderWidth) * style.borderWidthMultiplier)
                }
            }
            .shadow(
                color: .black.opacity(showsShadow ? (style == .liquid ? 0.25 : 0.15) : 0),
                radius: showsShadow ? style.shadowRadius : 0,
                x: 0,
                y: showsShadow ? (style == .liquid ? 15 : 8) : 0
            )
            .environment(\.colorScheme, .dark)
    }
}

extension View {
    func glassPanel(_ material: Material = .ultraThinMaterial, cornerRadius: CGFloat = 28, surfaceOpacity: Double = 1) -> some View {
        modifier(GlassSurface(
            shape: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous),
            material: material,
            tintStrength: 1.0,
            showsShadow: true,
            surfaceOpacity: surfaceOpacity
        ))
    }

    func glassCard(cornerRadius: CGFloat = 20, material: Material = .thinMaterial) -> some View {
        modifier(GlassSurface(
            shape: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous),
            material: material,
            tintStrength: 0.6,
            showsShadow: false
        ))
    }

    func glassCapsule(material: Material = .thinMaterial) -> some View {
        modifier(GlassSurface(
            shape: Capsule(),
            material: material,
            tintStrength: 0.6,
            showsShadow: false
        ))
    }
}

struct GlassButtonStyle: ButtonStyle {
    var tint: Color? = nil

    func makeBody(configuration: Configuration) -> some View {
        GlassButtonBody(configuration: configuration, tint: tint)
    }
}

private struct GlassButtonBody: View {
    let configuration: ButtonStyle.Configuration
    let tint: Color?

    @Environment(\.appTheme) private var theme
    @AppStorage(Pref.dockTextSize) private var dockTextSize = 11.0
    @State private var isHovering = false

    var body: some View {
        configuration.label
            .font(.system(size: max(13, dockTextSize + 4), weight: .semibold, design: .rounded))
            .foregroundStyle(tint == nil ? Color.white : Color.white)
            .padding(.horizontal, 28)
            .padding(.vertical, 13)
            .background {
                if let tint {
                    Capsule().fill(tint.gradient)
                } else {
                    Capsule().fill(.thickMaterial)
                    if theme.tintsBackground {
                        Capsule().fill(theme.panelTint.opacity(0.6))
                    }
                }
            }
            .overlay(Capsule().strokeBorder(theme.borderGradient, lineWidth: CGFloat(theme.borderWidth)))
            .shadow(color: .black.opacity(0.15), radius: 10, y: 4)
            .scaleEffect(configuration.isPressed ? 0.96 : (isHovering ? 1.02 : 1.0))
            .animation(.spring(response: 0.18, dampingFraction: 0.9), value: configuration.isPressed)
            .animation(.spring(response: 0.22, dampingFraction: 0.9), value: isHovering)
            .onHover { isHovering = $0 }
            .focusable(false)
    }
}

// MARK: - Ambient Mesh Drift

struct MeshOverlay: View {
    let theme: AppTheme
    @AppStorage(Pref.meshAnimationSpeed) private var animSpeed = 1.0
    @AppStorage(Pref.meshIntensity) private var meshIntensity = 1.0

    private struct Blob {
        let hueOffset: Double
        let speed: Double
        let phase: Double
    }

    private let blobs: [Blob] = [
        Blob(hueOffset: -40, speed: 0.07, phase: 0.0),
        Blob(hueOffset: 0, speed: 0.05, phase: 1.7),
        Blob(hueOffset: 40, speed: 0.06, phase: 3.1),
        Blob(hueOffset: 80, speed: 0.04, phase: 4.6),
        Blob(hueOffset: -80, speed: 0.05, phase: 5.9)
    ]

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 20.0)) { timeline in
            let t = timeline.date.timeIntervalSinceReferenceDate * animSpeed
            Canvas { gc, size in
                let radius = max(size.width, size.height) * 0.42
                for blob in blobs {
                    let x = size.width * (0.5 + 0.38 * sin(t * blob.speed + blob.phase))
                    let y = size.height * (0.5 + 0.38 * cos(t * blob.speed * 1.3 + blob.phase * 0.7))
                    let color = theme.color(
                        hueOffset: blob.hueOffset,
                        saturation: max(theme.saturation, 0.25),
                        brightness: 1.0
                    )
                    let rect = CGRect(x: x - radius, y: y - radius, width: radius * 2, height: radius * 2)
                    gc.fill(
                        Path(ellipseIn: rect),
                        with: .radialGradient(
                            Gradient(colors: [color.opacity(0.85 * meshIntensity), color.opacity(0)]),
                            center: CGPoint(x: x, y: y),
                            startRadius: 0,
                            endRadius: radius
                        )
                    )
                }
            }
        }
        .blendMode(.screen)
        .opacity(min(max(theme.meshBrightness, 0), 1) * 0.5)
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }
}

// MARK: - Wallpaper Manager (Bulletproof Copy Method)

enum WallpaperManager {
    static var appSupportDir: URL {
        let url = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0].appendingPathComponent("Stwdy", isDirectory: true)
        try? FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
        return url
    }

    static func saveWallpaper(from sourceURL: URL, for mode: WorkspaceMode) -> String? {
        let accessing = sourceURL.startAccessingSecurityScopedResource()
        defer { if accessing { sourceURL.stopAccessingSecurityScopedResource() } }
        
        let ext = sourceURL.pathExtension
        let destURL = appSupportDir.appendingPathComponent("\(mode.rawValue)-wallpaper.\(ext)")
        
        // Remove old wallpaper of same mode to avoid duplicates
        if let oldPath = UserDefaults.standard.string(forKey: pathKey(for: mode)) {
            try? FileManager.default.removeItem(atPath: oldPath)
        }
        
        do {
            try FileManager.default.copyItem(at: sourceURL, to: destURL)
            let path = destURL.path
            UserDefaults.standard.set(path, forKey: pathKey(for: mode))
            return path
        } catch {
            print("Failed to copy wallpaper: \(error)")
            return nil
        }
    }
    
    static func removeWallpaper(for mode: WorkspaceMode) {
        if let oldPath = UserDefaults.standard.string(forKey: pathKey(for: mode)) {
            try? FileManager.default.removeItem(atPath: oldPath)
            UserDefaults.standard.removeObject(forKey: pathKey(for: mode))
        }
    }
    
    static func getWallpaperURL(for mode: WorkspaceMode) -> URL? {
        guard let path = UserDefaults.standard.string(forKey: pathKey(for: mode)) else { return nil }
        let url = URL(fileURLWithPath: path)
        if FileManager.default.fileExists(atPath: url.path) {
            return url
        }
        return nil
    }
    
    private static func pathKey(for mode: WorkspaceMode) -> String {
        switch mode {
        case .home: return Pref.homeWallpaperPath
        case .focus: return Pref.focusWallpaperPath
        case .ambient: return Pref.ambientWallpaperPath
        }
    }
    
    static func isVideoFile(url: URL) -> Bool {
        let videoExtensions = ["mp4", "mov", "m4v", "avi", "mkv"]
        return videoExtensions.contains(url.pathExtension.lowercased())
    }

    static func isAnimatedImage(url: URL) -> Bool {
        let animatedExtensions = ["gif", "apng", "webp"]
        return animatedExtensions.contains(url.pathExtension.lowercased())
    }
}

extension NSImage {
    func averageLuminance() -> Double? {
        guard let cg = cgImage(forProposedRect: nil, context: nil, hints: nil) else { return nil }
        let side = 16
        var pixels = [UInt8](repeating: 0, count: side * side * 4)

        let drawn: Bool = pixels.withUnsafeMutableBytes { buffer in
            guard let context = CGContext(
                data: buffer.baseAddress,
                width: side,
                height: side,
                bitsPerComponent: 8,
                bytesPerRow: side * 4,
                space: CGColorSpaceCreateDeviceRGB(),
                bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
            ) else { return false }
            context.interpolationQuality = .medium
            context.draw(cg, in: CGRect(x: 0, y: 0, width: side, height: side))
            return true
        }
        guard drawn else { return nil }

        var total = 0.0
        var index = 0
        while index < pixels.count {
            let r = Double(pixels[index]) / 255
            let g = Double(pixels[index + 1]) / 255
            let b = Double(pixels[index + 2]) / 255
            total += 0.2126 * r + 0.7152 * g + 0.0722 * b
            index += 4
        }
        return total / Double(side * side)
    }
}

// MARK: - Workspace Wallpaper Effects

struct WorkspaceBackgroundView: View {
    let mode: WorkspaceMode
    let url: URL?
    let theme: AppTheme

    @AppStorage private var blurStyle: String
    @AppStorage private var blurAmount: Double
    @AppStorage private var blurFocus: Double
    @AppStorage private var blurFocusX: Double
    @AppStorage private var blurFocusSize: Double
    @AppStorage private var brightness: Double
    @AppStorage private var saturation: Double
    @AppStorage private var contrast: Double
    @AppStorage private var vignette: Double
    @AppStorage private var backgroundOpacity: Double

    init(mode: WorkspaceMode, url: URL?, theme: AppTheme) {
        self.mode = mode
        self.url = url
        self.theme = theme
        let key = mode.rawValue
        _blurStyle = AppStorage(wrappedValue: "None", Pref.backgroundBlurStyle(key))
        _blurAmount = AppStorage(wrappedValue: 12.0, Pref.backgroundBlurAmount(key))
        _blurFocus = AppStorage(wrappedValue: 0.48, Pref.backgroundBlurFocus(key))
        _blurFocusX = AppStorage(wrappedValue: 0.5, Pref.backgroundBlurFocusX(key))
        _blurFocusSize = AppStorage(wrappedValue: 0.42, Pref.backgroundBlurFocusSize(key))
        _brightness = AppStorage(wrappedValue: 1.0, Pref.backgroundBrightness(key))
        _saturation = AppStorage(wrappedValue: 1.0, Pref.backgroundSaturation(key))
        _contrast = AppStorage(wrappedValue: 1.0, Pref.backgroundContrast(key))
        _vignette = AppStorage(wrappedValue: 0.0, Pref.backgroundVignette(key))
        _backgroundOpacity = AppStorage(wrappedValue: 1.0, Pref.backgroundOpacity(key))
    }

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                effectBackground(in: proxy.size)
                    .brightness(brightness - 1.0)
                    .brightness((theme.surfaceBrightness - 0.5) * 0.4)
                    .saturation(saturation)
                    .contrast(contrast)
                    .opacity(backgroundOpacity)

                if vignette > 0.001 {
                    RadialGradient(
                        colors: [.clear, .black.opacity(vignette)],
                        center: .center,
                        startRadius: min(proxy.size.width, proxy.size.height) * 0.22,
                        endRadius: max(proxy.size.width, proxy.size.height) * 0.78
                    )
                    .allowsHitTesting(false)
                }
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
            .clipped()
        }
        .animation(.easeInOut(duration: 0.22), value: blurStyle)
        .animation(.easeInOut(duration: 0.22), value: blurAmount)
        .animation(.easeInOut(duration: 0.22), value: brightness)
        .animation(.easeInOut(duration: 0.22), value: saturation)
        .animation(.easeInOut(duration: 0.22), value: contrast)
        .animation(.easeInOut(duration: 0.22), value: backgroundOpacity)
        .animation(.easeInOut(duration: 0.22), value: blurFocus)
        .animation(.easeInOut(duration: 0.22), value: blurFocusX)
        .animation(.easeInOut(duration: 0.22), value: blurFocusSize)
        .animation(.easeInOut(duration: 0.22), value: vignette)
    }

    @ViewBuilder
    private func effectBackground(in size: CGSize) -> some View {
        let radius = CGFloat(min(max(blurAmount, 0), 48))
        switch blurStyle {
        case "Gaussian":
            backgroundBase(in: size).blur(radius: radius)
        case "Soft Focus":
            backgroundBase(in: size).blur(radius: radius * 0.38)
        case "Radial":
            ZStack {
                backgroundBase(in: size)
                backgroundBase(in: size)
                    .blur(radius: radius)
                    .mask {
                        RadialGradient(
                            colors: [.white, .white.opacity(0.82), .clear],
                            center: UnitPoint(x: CGFloat(min(max(blurFocusX, 0), 1)), y: CGFloat(min(max(blurFocus, 0), 1))),
                            startRadius: min(size.width, size.height) * 0.04,
                            endRadius: max(size.width, size.height) * CGFloat(min(max(blurFocusSize, 0.1), 0.95))
                        )
                    }
            }
        case "Tilt Shift":
            ZStack {
                backgroundBase(in: size)
                backgroundBase(in: size)
                    .blur(radius: radius)
                    .mask {
                        LinearGradient(stops: [
                            .init(color: .white, location: 0.0),
                            .init(color: .white.opacity(0.75), location: 0.18),
                            .init(color: .clear, location: 0.43),
                            .init(color: .clear, location: 0.57),
                            .init(color: .white.opacity(0.75), location: 0.82),
                            .init(color: .white, location: 1.0)
                        ], startPoint: .top, endPoint: .bottom)
                    }
            }
        case "Glass":
            ZStack {
                backgroundBase(in: size).blur(radius: radius * 0.55)
                Rectangle()
                    .fill(.ultraThinMaterial)
                    .opacity(min(0.78, max(0.12, blurAmount / 42)))
            }
        default:
            backgroundBase(in: size)
        }
    }

    @ViewBuilder
    private func backgroundBase(in size: CGSize) -> some View {
        if let url {
            WallpaperView(url: url)
                .frame(width: size.width, height: size.height)
                .clipped()
        } else {
            DefaultBackdrop(theme: theme)
                .frame(width: size.width, height: size.height)
                .clipped()
        }
    }
}

struct WorkspaceFogOverlay: View {
    let mode: WorkspaceMode
    @AppStorage private var density: Double
    @AppStorage private var isDark: Bool

    init(mode: WorkspaceMode) {
        self.mode = mode
        _density = AppStorage(wrappedValue: 0.25, Pref.workspaceFogDensity(mode.rawValue))
        _isDark = AppStorage(wrappedValue: true, Pref.workspaceFogIsDark(mode.rawValue))
    }

    var body: some View {
        Rectangle()
            .fill(isDark ? Color.black : Color.white)
            .opacity(min(max(density, 0), 0.9))
            .ignoresSafeArea()
            .allowsHitTesting(false)
            .onAppear {
                let defaults = UserDefaults.standard
                if defaults.object(forKey: Pref.workspaceFogDensity(mode.rawValue)) == nil {
                    density = defaults.object(forKey: Pref.fogDensity) as? Double ?? 0.25
                }
                if defaults.object(forKey: Pref.workspaceFogIsDark(mode.rawValue)) == nil {
                    isDark = defaults.object(forKey: Pref.fogIsDark) as? Bool ?? true
                }
            }
            .animation(.easeInOut(duration: 0.22), value: density)
    }
}

// MARK: - Wallpaper Views

struct VideoLoopView: NSViewRepresentable {
    let url: URL

    func makeNSView(context: Context) -> NSView {
        let view = NSView()
        view.wantsLayer = true

        let playerItem = AVPlayerItem(url: url)
        let queuePlayer = AVQueuePlayer()
        let looper = AVPlayerLooper(player: queuePlayer, templateItem: playerItem)

        context.coordinator.looper = looper
        context.coordinator.player = queuePlayer

        let playerLayer = AVPlayerLayer(player: queuePlayer)
        playerLayer.videoGravity = .resizeAspectFill
        view.layer = playerLayer

        queuePlayer.isMuted = true
        queuePlayer.play()

        return view
    }

    func updateNSView(_ nsView: NSView, context: Context) {}

    func makeCoordinator() -> Coordinator { Coordinator() }

    class Coordinator {
        var looper: AVPlayerLooper?
        var player: AVQueuePlayer?
    }
}

struct AnimatedGIFView: NSViewRepresentable {
    let image: NSImage
    
    func makeNSView(context: Context) -> NSImageView {
        let view = NSImageView()
        view.imageScaling = .scaleProportionallyUpOrDown
        view.animates = true
        view.image = image
        return view
    }
    
    func updateNSView(_ nsView: NSImageView, context: Context) {
        nsView.image = image
    }
}

struct WallpaperView: View {
    let url: URL

    @State private var image: NSImage?
    @State private var isAnimated: Bool = false
    @State private var isVideo: Bool = false

    var body: some View {
        Group {
            if isVideo {
                VideoLoopView(url: url)
            } else if let image = image {
                if isAnimated {
                    AnimatedGIFView(image: image)
                } else {
                    Image(nsImage: image)
                        .resizable()
                        .scaledToFill()
                }
            } else {
                Color.clear
            }
        }
        .onAppear { load() }
    }

    private func load() {
        isVideo = WallpaperManager.isVideoFile(url: url)
        if !isVideo {
            image = NSImage(contentsOf: url)
            isAnimated = WallpaperManager.isAnimatedImage(url: url)
        }
    }
}

// MARK: - Timer Presets & Notifications

enum TimerMode: String, CaseIterable, Identifiable {
    case focus, shortBreak, longBreak

    var id: String { rawValue }

    var title: String {
        switch self {
        case .focus: return "Focus"
        case .shortBreak: return "Short Break"
        case .longBreak: return "Long Break"
        }
    }

    var storageKey: String {
        switch self {
        case .focus: return Pref.focusMinutes
        case .shortBreak: return Pref.shortBreakMinutes
        case .longBreak: return Pref.longBreakMinutes
        }
    }

    var defaultMinutes: Int {
        switch self {
        case .focus: return 25
        case .shortBreak: return 5
        case .longBreak: return 15
        }
    }

    var tint: Color {
        let defaults = UserDefaults.standard
        switch self {
        case .focus:
            return Self.absoluteBrightnessColor(
                hue: defaults.object(forKey: Pref.focusTintHue) as? Double ?? 10.0,
                saturation: defaults.object(forKey: Pref.focusTintSaturation) as? Double ?? 0.75,
                brightness: defaults.object(forKey: Pref.focusTintBrightness) as? Double ?? 0.62
            )
        case .shortBreak:
            return Self.absoluteBrightnessColor(
                hue: defaults.object(forKey: Pref.shortBreakTintHue) as? Double ?? 150.0,
                saturation: defaults.object(forKey: Pref.shortBreakTintSaturation) as? Double ?? 0.70,
                brightness: defaults.object(forKey: Pref.shortBreakTintBrightness) as? Double ?? 0.60
            )
        case .longBreak:
            return Self.absoluteBrightnessColor(
                hue: defaults.object(forKey: Pref.longBreakTintHue) as? Double ?? 215.0,
                saturation: defaults.object(forKey: Pref.longBreakTintSaturation) as? Double ?? 0.75,
                brightness: defaults.object(forKey: Pref.longBreakTintBrightness) as? Double ?? 0.64
            )
        }
    }

    /// Maps the full slider range to absolute black -> hue color -> absolute white.
    /// The hue and saturation define the midpoint; brightness controls its position
    /// on this luminance ramp rather than merely changing HSB value.
    static func migrateLegacyBrightnessRampIfNeeded() {
        let defaults = UserDefaults.standard
        let migrationKey = "stwdy.focusColorRampMigration.v1"
        guard !defaults.bool(forKey: migrationKey) else { return }
        for key in [Pref.focusTintBrightness, Pref.shortBreakTintBrightness, Pref.longBreakTintBrightness] {
            if let oldValue = defaults.object(forKey: key) as? Double {
                // In the old HSB control, 1.0 represented the full hue color.
                // That color now sits at the midpoint of the expanded ramp.
                defaults.set(min(max(oldValue, 0), 1) * 0.5, forKey: key)
            }
        }
        defaults.set(true, forKey: migrationKey)
    }

    static func absoluteBrightnessColor(hue: Double, saturation: Double, brightness: Double) -> Color {
        let wrappedHue = ((hue.truncatingRemainder(dividingBy: 360)) + 360).truncatingRemainder(dividingBy: 360)
        let h = wrappedHue / 60.0
        let s = min(max(saturation, 0), 1)
        let chroma = s
        let x = chroma * (1 - abs((h.truncatingRemainder(dividingBy: 2)) - 1))

        let rawRGB: (Double, Double, Double)
        switch Int(h) {
        case 0: rawRGB = (chroma, x, 0)
        case 1: rawRGB = (x, chroma, 0)
        case 2: rawRGB = (0, chroma, x)
        case 3: rawRGB = (0, x, chroma)
        case 4: rawRGB = (x, 0, chroma)
        default: rawRGB = (chroma, 0, x)
        }
        let minComponent = 1 - chroma
        let rgb = (rawRGB.0 + minComponent, rawRGB.1 + minComponent, rawRGB.2 + minComponent)

        let level = min(max(brightness, 0), 1)
        let r: Double
        let g: Double
        let b: Double
        if level <= 0.5 {
            let scale = level * 2
            r = rgb.0 * scale
            g = rgb.1 * scale
            b = rgb.2 * scale
        } else {
            let whiteMix = (level - 0.5) * 2
            r = rgb.0 * (1 - whiteMix) + whiteMix
            g = rgb.1 * (1 - whiteMix) + whiteMix
            b = rgb.2 * (1 - whiteMix) + whiteMix
        }
        return Color(red: r, green: g, blue: b)
    }
}

struct TimerPreset: Identifiable, Codable, Equatable {
    var id: String
    var name: String
    var focus: Int
    var shortBreak: Int
    var longBreak: Int
    var rounds: Int
    var isBuiltIn: Bool = false

    static let builtIns: [TimerPreset] = [
        TimerPreset(id: "pomodoro", name: "Pomodoro (25/5)", focus: 25, shortBreak: 5, longBreak: 15, rounds: 4, isBuiltIn: true),
        TimerPreset(id: "rule5117", name: "Ultradian (51/17)", focus: 51, shortBreak: 17, longBreak: 30, rounds: 3, isBuiltIn: true),
        TimerPreset(id: "deepwork", name: "Deep Work (90/20)", focus: 90, shortBreak: 20, longBreak: 30, rounds: 2, isBuiltIn: true)
    ]

    static var custom: [TimerPreset] {
        guard let data = UserDefaults.standard.data(forKey: Pref.customPresets),
              let presets = try? JSONDecoder().decode([TimerPreset].self, from: data) else { return [] }
        return presets
    }

    static var all: [TimerPreset] { builtIns + custom }

    static func apply(_ preset: TimerPreset) {
        UserDefaults.standard.set(preset.focus, forKey: Pref.focusMinutes)
        UserDefaults.standard.set(preset.shortBreak, forKey: Pref.shortBreakMinutes)
        UserDefaults.standard.set(preset.longBreak, forKey: Pref.longBreakMinutes)
        UserDefaults.standard.set(preset.rounds, forKey: Pref.roundsBeforeLongBreak)
        UserDefaults.standard.set(preset.id, forKey: Pref.selectedPreset)
    }
}

enum AudioHelper {
    static func playSound(named soundName: String) {
        let volume = Float(UserDefaults.standard.double(forKey: Pref.alertVolume))
        if soundName == "System Beep" {
            NSSound.beep()
            return
        }
        guard let sound = NSSound(named: NSSound.Name(soundName)) else {
            NSSound.beep()
            return
        }
        sound.volume = volume > 0 ? volume : 1.0
        sound.play()
    }
}

enum AppNotifier {
    static func requestAuthorization() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { _, _ in }
    }

    static func send(title: String, subtitle: String) {
        guard UserDefaults.standard.bool(forKey: Pref.enableBreakNotifications) else { return }
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = subtitle
        content.sound = .default

        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: nil)
        UNUserNotificationCenter.current().add(request)
    }
}

// MARK: - Stores

struct DayStats: Codable, Equatable {
    var focusSeconds = 0
    var breakSeconds = 0
    var tasksCompleted = 0
    var focusRounds = 0

    var hasFocusActivity: Bool { focusSeconds >= 60 || focusRounds > 0 }
}

struct DayBar: Identifiable {
    let id: String
    let date: Date
    let stats: DayStats
    let isToday: Bool
}

enum DurationFormat {
    static func short(_ seconds: Int) -> String {
        let h = seconds / 3600
        let m = (seconds % 3600) / 60
        let s = seconds % 60
        if h > 0 { return "\(h)h \(m)m" }
        if m > 0 { return "\(m)m" }
        return "\(s)s"
    }
}

@Observable @MainActor
final class StatsStore {
    private(set) var days: [String: DayStats] = [:]
    @ObservationIgnored private let defaultsKey = "stwdy.stats.v1"
    @ObservationIgnored private let calendar = Calendar.current

    init() { load() }

    func key(for date: Date) -> String {
        let c = calendar.dateComponents([.year, .month, .day], from: date)
        let y = c.year ?? 0
        let m = c.month ?? 0
        let d = c.day ?? 0
        return "\(y)-\(m < 10 ? "0" : "")\(m)-\(d < 10 ? "0" : "")\(d)"
    }

    var today: DayStats { days[key(for: Date())] ?? DayStats() }

    func lastSevenDays() -> [DayBar] {
        let todayStart = calendar.startOfDay(for: Date())
        return (0..<7).reversed().compactMap { offset -> DayBar? in
            guard let date = calendar.date(byAdding: .day, value: -offset, to: todayStart) else { return nil }
            let k = key(for: date)
            return DayBar(id: k, date: date, stats: days[k] ?? DayStats(), isToday: offset == 0)
        }
    }

    var currentStreak: Int {
        let today = calendar.startOfDay(for: Date())
        if hasFocusActivity(on: today) {
            return streakEnding(at: today)
        }
        guard let yesterday = calendar.date(byAdding: .day, value: -1, to: today) else { return 0 }
        if hasFocusActivity(on: yesterday) {
            return streakEnding(at: yesterday)
        }
        return 0
    }

    private func streakEnding(at endDate: Date) -> Int {
        var streak = 0
        var cursor = endDate
        while hasFocusActivity(on: cursor) {
            streak += 1
            guard let previous = calendar.date(byAdding: .day, value: -1, to: cursor) else { break }
            cursor = previous
        }
        return streak
    }

    var focusScore: Int {
        let today = self.today
        let goal = UserDefaults.standard.double(forKey: Pref.focusScoreGoal)
        let target = goal > 0 ? goal : 4.0
        let progress = min(1.0, Double(today.focusRounds) / target)
        let taskBonus = min(1.0, Double(today.tasksCompleted) / 5.0)
        return Int(((progress * 0.7) + (taskBonus * 0.3)) * 100)
    }

    private func hasFocusActivity(on date: Date) -> Bool {
        (days[key(for: date)] ?? DayStats()).hasFocusActivity
    }

    func addFocus(seconds: Int) { mutateToday { $0.focusSeconds += seconds } }
    func addBreak(seconds: Int) { mutateToday { $0.breakSeconds += seconds } }
    func recordRound() { mutateToday { $0.focusRounds += 1 } }
    func recordTaskCompleted() { mutateToday { $0.tasksCompleted += 1 } }
    func undoTaskCompleted() { mutateToday { $0.tasksCompleted = max(0, $0.tasksCompleted - 1) } }
    func resetAll() { days = [:]; save() }

    func exportCSV() -> String {
        var csv = "Date,FocusSeconds,BreakSeconds,TasksCompleted,Rounds\n"
        for (key, stats) in days.sorted(by: { $0.key < $1.key }) {
            csv += "\(key),\(stats.focusSeconds),\(stats.breakSeconds),\(stats.tasksCompleted),\(stats.focusRounds)\n"
        }
        return csv
    }

    private func mutateToday(_ change: (inout DayStats) -> Void) {
        let k = key(for: Date())
        var entry = days[k] ?? DayStats()
        change(&entry)
        days[k] = entry
        save()
    }

    private func save() {
        if days.count > 400 {
            let keep = days.keys.sorted().suffix(400)
            days = days.filter { keep.contains($0.key) }
        }
        if let data = try? JSONEncoder().encode(days) {
            UserDefaults.standard.set(data, forKey: defaultsKey)
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: defaultsKey),
              let decoded = try? JSONDecoder().decode([String: DayStats].self, from: data) else { return }
        days = decoded
    }
}

@Observable @MainActor
final class TimerModel {
    private(set) var mode: TimerMode = .focus
    private(set) var remaining: Int
    private(set) var total: Int
    private(set) var isRunning = false
    private(set) var cycleRounds = 0

    @ObservationIgnored private var endDate: Date?
    @ObservationIgnored private var ticker: Task<Void, Never>?
    @ObservationIgnored private let stats: StatsStore

    init(stats: StatsStore) {
        self.stats = stats
        let seconds = TimerModel.minutes(for: .focus) * 60
        self.remaining = seconds
        self.total = seconds
    }

    static func minutes(for mode: TimerMode) -> Int {
        let stored = UserDefaults.standard.object(forKey: mode.storageKey) as? Int
        return max(1, stored ?? mode.defaultMinutes)
    }

    static var roundsBeforeLongBreak: Int {
        let stored = UserDefaults.standard.object(forKey: Pref.roundsBeforeLongBreak) as? Int
        return max(2, stored ?? 4)
    }

    static var autoStartNext: Bool {
        UserDefaults.standard.bool(forKey: Pref.autoStartNext)
    }

    var display: String {
        let minutes = remaining / 60
        let seconds = remaining % 60
        return "\(Self.twoDigits(minutes)):\(Self.twoDigits(seconds))"
    }

    var progress: Double {
        guard total > 0 else { return 0 }
        return min(max(1 - Double(remaining) / Double(total), 0), 1)
    }

    var breakSuggestion: String {
        let suggestions = ["Stretch your legs", "Drink some water", "Look out the window", "Take 5 deep breaths", "Rest your eyes"]
        return suggestions.randomElement() ?? "Rest"
    }

    private static func twoDigits(_ value: Int) -> String {
        value < 10 ? "0\(value)" : "\(value)"
    }

    func toggle() {
        if isRunning { pause() } else { start() }
    }

    func start() {
        guard !isRunning else { return }
        if remaining <= 0 { remaining = total }
        endDate = Date().addingTimeInterval(TimeInterval(remaining))
        isRunning = true
        ticker?.cancel()
        ticker = Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(200))
                guard !Task.isCancelled, let self else { return }
                self.tick()
            }
        }
    }

    func pause() {
        isRunning = false
        endDate = nil
        ticker?.cancel()
        ticker = nil
    }

    func reset() {
        pause()
        total = Self.minutes(for: mode) * 60
        remaining = total
    }

    func skipToNext() {
        finishSession()
    }

    func adjustTime(by minutes: Int) {
        let delta = minutes * 60
        let newRemaining = max(10, remaining + delta)
        remaining = newRemaining
        total = max(total, newRemaining)
        if isRunning {
            endDate = Date().addingTimeInterval(TimeInterval(remaining))
        }
    }

    func select(_ newMode: TimerMode) {
        pause()
        mode = newMode
        total = Self.minutes(for: newMode) * 60
        remaining = total
    }

    func applySettings() {
        guard !isRunning else { return }
        total = Self.minutes(for: mode) * 60
        remaining = total
    }

    private func tick() {
        guard isRunning, let endDate else { return }
        let secondsLeft = max(0, Int(ceil(endDate.timeIntervalSinceNow)))
        let elapsed = remaining - secondsLeft
        if elapsed > 0 {
            remaining = secondsLeft
            if mode == .focus { stats.addFocus(seconds: elapsed) } else { stats.addBreak(seconds: elapsed) }
        }
        if remaining == 0 { finishSession() }
    }

    private func finishSession() {
        pause()
        let soundName = UserDefaults.standard.string(forKey: Pref.selectedSound) ?? "Glass"
        AudioHelper.playSound(named: soundName)

        let next: TimerMode
        switch mode {
        case .focus:
            stats.recordRound()
            cycleRounds += 1
            next = cycleRounds >= Self.roundsBeforeLongBreak ? .longBreak : .shortBreak
            AppNotifier.send(title: "Focus Round Complete! 🎉", subtitle: "Time for a well-deserved \(next.title.lowercased()).")
        case .shortBreak:
            next = .focus
            AppNotifier.send(title: "Break Finished ⚡️", subtitle: "Ready to step back into the flow?")
        case .longBreak:
            cycleRounds = 0
            next = .focus
            AppNotifier.send(title: "Long Break Ended 🌟", subtitle: "New cycle ready to begin.")
        }

        mode = next
        total = Self.minutes(for: next) * 60
        remaining = total

        if Self.autoStartNext { start() }
    }
}

// MARK: - TodoStore & Quotes

struct TodoItem: Identifiable, Codable, Equatable {
    var id = UUID()
    var title: String
    var isDone = false
    var createdAt = Date()
    var isMIT: Bool = false
}

@Observable @MainActor
final class TodoStore {
    var items: [TodoItem] = []
    var draft = ""

    @ObservationIgnored private let defaultsKey = "stwdy.todos.v1"

    init() { load() }

    var openCount: Int { items.filter { !$0.isDone }.count }
    var doneCount: Int { items.filter { $0.isDone }.count }
    var activeMIT: TodoItem? { items.first(where: { $0.isMIT && !$0.isDone }) }

    @discardableResult
    func addDraft() -> Bool {
        let title = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !title.isEmpty else { return false }
        items.insert(TodoItem(title: title), at: 0)
        draft = ""
        save()
        return true
    }

    func setMIT(_ id: UUID) {
        for index in items.indices {
            items[index].isMIT = (items[index].id == id)
        }
        save()
    }

    func addMultiple(from text: String) {
        let lines = text.split(whereSeparator: \.isNewline).map(String.init)
        for line in lines {
            let title = line.trimmingCharacters(in: .whitespacesAndNewlines)
            if !title.isEmpty { items.insert(TodoItem(title: title), at: 0) }
        }
        save()
    }

    func toggle(_ id: UUID) -> Bool {
        guard let index = items.firstIndex(where: { $0.id == id }) else { return false }
        items[index].isDone.toggle()
        save()
        return items[index].isDone
    }

    func delete(_ id: UUID) {
        items.removeAll { $0.id == id }
        save()
    }

    func clearCompleted() {
        items.removeAll { $0.isDone }
        save()
    }

    private func save() {
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: defaultsKey)
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: defaultsKey),
              let decoded = try? JSONDecoder().decode([TodoItem].self, from: data) else { return }
        items = decoded
    }
}

struct Quote {
    let text: String
    let author: String

    static let all: [Quote] = [
        Quote(text: "We are what we repeatedly do. Excellence, then, is not an act, but a habit.", author: "Will Durant"),
        Quote(text: "It does not matter how slowly you go as long as you do not stop.", author: "Confucius"),
        Quote(text: "Well begun is half done.", author: "Aristotle"),
        Quote(text: "A journey of a thousand miles begins with a single step.", author: "Lao Tzu"),
        Quote(text: "Nothing will work unless you do.", author: "Maya Angelou"),
        Quote(text: "Do what you can, with what you have, where you are.", author: "Theodore Roosevelt"),
        Quote(text: "Concentrate all your thoughts upon the work at hand.", author: "Alexander Graham Bell"),
        Quote(text: "Action is the foundational key to all success.", author: "Pablo Picasso"),
        Quote(text: "It is not that we have a short time to live, but that we waste a lot of it.", author: "Seneca"),
        Quote(text: "Wherever you are, be all there.", author: "Jim Elliot"),
        Quote(text: "Focus on being productive instead of busy.", author: "Tim Ferriss"),
        Quote(text: "You can't use up creativity. The more you use, the more you have.", author: "Maya Angelou"),
        Quote(text: "The impediment to action advances action. What stands in the way becomes the way.", author: "Marcus Aurelius"),
        Quote(text: "Simplicity is the ultimate sophistication.", author: "Leonardo da Vinci"),
        Quote(text: "Amateurs sit and wait for inspiration, the rest of us just get up and go to work.", author: "Stephen King"),
        Quote(text: "It always seems impossible until it's done.", author: "Nelson Mandela"),
        Quote(text: "If you spend too much time thinking about a thing, you'll never get it done.", author: "Bruce Lee"),
        Quote(text: "The best way to predict the future is to invent it.", author: "Alan Kay"),
        Quote(text: "What we fear of doing most is usually what we most need to do.", author: "Tim Ferriss"),
        Quote(text: "You do not rise to the level of your goals. You fall to the level of your systems.", author: "James Clear"),
        Quote(text: "Clarity about what matters provides clarity about what does not.", author: "Cal Newport"),
        Quote(text: "The secret of getting ahead is getting started.", author: "Mark Twain"),
        Quote(text: "Continuous improvement is better than delayed perfection.", author: "Mark Twain"),
        Quote(text: "Either you run the day or the day runs you.", author: "Jim Rohn"),
        Quote(text: "You miss 100% of the shots you don't take.", author: "Wayne Gretzky"),
        Quote(text: "Great things are done by a series of small things brought together.", author: "Vincent Van Gogh"),
        Quote(text: "The only way to do great work is to love what you do.", author: "Steve Jobs"),
        Quote(text: "Your time is limited, so don't waste it living someone else's life.", author: "Steve Jobs"),
        Quote(text: "Success is not final, failure is not fatal: it is the courage to continue that counts.", author: "Winston Churchill"),
        Quote(text: "Happiness is not something ready made. It comes from your own actions.", author: "Dalai Lama"),
        Quote(text: "The mind is everything. What you think you become.", author: "Buddha"),
        Quote(text: "Quality is not an act, it is a habit.", author: "Aristotle"),
        Quote(text: "The journey of a thousand miles begins with one step.", author: "Lao Tzu"),
        Quote(text: "To improve is to change; to be perfect is to change often.", author: "Winston Churchill"),
        Quote(text: "Efficiency is doing things right; effectiveness is doing the right things.", author: "Peter Drucker"),
        Quote(text: "A good plan violently executed now is better than a perfect plan executed next week", author: "George S. Patton"),
        Quote(text: "If you fell down yesterday, stand up today.", author: "H. G. Wells"),
        Quote(text: "Our greatest weakness lies in giving up. The most certain way to succeed is always to try just one more time", author: "Thomas A. Edison"),
        Quote(text: "Don't watch the clock; do what it does. Keep going.", author: "Sam Levenson"),
        Quote(text: "The best and most beautiful things in the world cannot be seen or even touched - they must be felt with the heart.", author: "Helen Keller"),
        Quote(text: "You're looking at star that's so bright that there's just nothing else in the sky. I'm glad I kept going, I really wanted to win at least once", author: "Hackingnoises"),
    ]
}

enum ActiveSheet: String, Identifiable, CaseIterable {
    case todo, notes, stats, settings

    var id: String { rawValue }

    var title: String {
        switch self {
        case .todo: return "Tasks"
        case .notes: return "Notes"
        case .stats: return "Stats"
        case .settings: return "Settings"
        }
    }

    var symbol: String {
        switch self {
        case .todo: return "checklist"
        case .notes: return "note.text"
        case .stats: return "chart.bar.xaxis"
        case .settings: return "slider.horizontal.3"
        }
    }

    var shortcut: KeyEquivalent {
        switch self {
        case .todo: return "1"
        case .notes: return "2"
        case .stats: return "3"
        case .settings: return "4"
        }
    }

    var size: CGSize {
        switch self {
        case .todo: return CGSize(width: 580, height: 640)
        case .notes: return CGSize(width: 660, height: 560)
        case .stats: return CGSize(width: 780, height: 660)
        case .settings: return CGSize(width: 900, height: 740)
        }
    }
}

// MARK: - ContentView

struct ContentView: View {
    @AppStorage(Pref.fogDensity) private var fogDensity = 0.25
    @AppStorage(Pref.fogIsDark) private var fogIsDark = true

    @AppStorage(Pref.homeWallpaperPath) private var homePath = ""
    @AppStorage(Pref.focusWallpaperPath) private var focusPath = ""
    @AppStorage(Pref.ambientWallpaperPath) private var ambientPath = ""

    @AppStorage(Pref.focusMinutes) private var focusMinutes = 25
    @AppStorage(Pref.shortBreakMinutes) private var shortBreakMinutes = 5
    @AppStorage(Pref.longBreakMinutes) private var longBreakMinutes = 15

    @AppStorage(Pref.themeMode) private var themeMode: ThemeMode = .dark
    @AppStorage(Pref.paletteStyle) private var paletteStyle: PaletteStyle = .neutral
    @AppStorage(Pref.accentHue) private var accentHue = 232.0
    @AppStorage(Pref.intensity) private var intensity = 0.73
    @AppStorage(Pref.applyIntensityToBackground) private var tintsBackground = true
    @AppStorage(Pref.surfaceBrightness) private var surfaceBrightness = 0.5
    @AppStorage(Pref.meshBrightness) private var meshBrightness = 1.0
    @AppStorage(Pref.borderOpacity) private var borderOpacity = 0.45
    @AppStorage(Pref.borderWidth) private var borderWidth = 1.0
    @AppStorage(Pref.gridSize) private var gridSize = 40.0

    @AppStorage(Pref.homeShowQuote) private var homeShowQuote = true
    @AppStorage(Pref.homeShowClock) private var homeShowClock = true

    @Environment(TimerModel.self) private var timer
    @Environment(StatsStore.self) private var stats
    @Environment(\.openWindow) private var openWindow

    @State private var currentMode: WorkspaceMode = .focus
    @State private var isLayoutEditing = false
    @State private var isZenMode = false

    @State private var homeOffset: CGSize = .zero
    @State private var focusOffset: CGSize = .zero
    @State private var ambientOffset: CGSize = .zero
    @State private var dragStartOffset: CGSize = .zero

    @State private var activeSheet: ActiveSheet?
    @State private var wallpaperLuminance = 0.25

    private var activePath: String {
        switch currentMode {
        case .home: return homePath
        case .focus: return focusPath
        case .ambient: return ambientPath
        }
    }

    private var activeURL: URL? {
        guard !activePath.isEmpty else { return nil }
        let url = URL(fileURLWithPath: activePath)
        return FileManager.default.fileExists(atPath: url.path) ? url : nil
    }

    private var activeFogDensity: Double {
        let stored = UserDefaults.standard.object(forKey: Pref.workspaceFogDensity(currentMode.rawValue)) as? Double
        return min(max(stored ?? fogDensity, 0), 0.9)
    }
    private var activeFogIsDark: Bool {
        UserDefaults.standard.object(forKey: Pref.workspaceFogIsDark(currentMode.rawValue)) as? Bool ?? fogIsDark
    }
    private var durationSignature: [Int] { [focusMinutes, shortBreakMinutes, longBreakMinutes] }

    private var resolvedIsDark: Bool {
        switch themeMode {
        case .light: return false
        case .dark: return true
        case .auto:
            let fogLuma = activeFogIsDark ? 0.0 : 1.0
            let effective = wallpaperLuminance * (1 - activeFogDensity) + fogLuma * activeFogDensity
            return effective < 0.55
        }
    }

    var theme: AppTheme {
        AppTheme(
            mode: themeMode,
            palette: paletteStyle,
            hue: accentHue,
            intensity: intensity,
            tintsBackground: tintsBackground,
            surfaceBrightness: surfaceBrightness,
            meshBrightness: meshBrightness,
            isDark: resolvedIsDark,
            borderOpacity: borderOpacity,
            borderWidth: borderWidth
        )
    }

    var body: some View {
        let currentTheme = self.theme

        ZStack {
            backgroundLayer(currentTheme)
            tintLayer(currentTheme)
            if currentTheme.meshBrightness > 0.001 {
                MeshOverlay(theme: currentTheme)
            }
            WorkspaceFogOverlay(mode: currentMode)
                .id(currentMode.rawValue)

            workspaceCanvas
                .disabled(activeSheet != nil)

            if !isZenMode {
                chromeLayer
                    .transition(.opacity)
            } else {
                zenModeExitChip
            }

            modalLayer
        }
        .frame(minWidth: 960, minHeight: 680)
        .environment(\.appTheme, currentTheme)
        .tint(currentTheme.accent)
        .preferredColorScheme(.dark)
        .focusEffectDisabled()
        .animation(.smooth(duration: 0.3), value: activeSheet)
        .animation(.snappy, value: currentMode)
        .task(id: activePath) { loadWallpaperLuminance() }
        .onChange(of: durationSignature) { timer.applySettings() }
        .onAppear {
            AppNotifier.requestAuthorization()
            TimerMode.migrateLegacyBrightnessRampIfNeeded()
        }
    }

    private var zenModeExitChip: some View {
        VStack {
            HStack {
                Spacer()
                Button {
                    withAnimation(.snappy) { isZenMode = false }
                } label: {
                    Label("Exit Zen (Z)", systemImage: "arrow.down.right.and.arrow.up.left")
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .glassCapsule()
                }
                .buttonStyle(.plain)
                .keyboardShortcut("z", modifiers: [])
                .padding(20)
            }
            Spacer()
        }
    }

    @ViewBuilder
    private var workspaceCanvas: some View {
        ZStack {
            switch currentMode {
            case .home:
                HomeDashboardView()
                    .offset(homeOffset)
                    .gesture(layoutDragGesture(for: .home, offset: $homeOffset))
                    .transition(.opacity.combined(with: .scale(scale: 0.96)))

            case .focus:
                TimerView(onOpenTasks: { activeSheet = .todo })
                    .offset(focusOffset)
                    .gesture(layoutDragGesture(for: .focus, offset: $focusOffset))
                    .transition(.opacity.combined(with: .scale(scale: 0.96)))

            case .ambient:
                AmbientClockView()
                    .offset(ambientOffset)
                    .gesture(layoutDragGesture(for: .ambient, offset: $ambientOffset))
                    .transition(.opacity.combined(with: .scale(scale: 0.96)))
            }
        }
    }

    private func layoutDragGesture(for mode: WorkspaceMode, offset: Binding<CGSize>) -> some Gesture {
        DragGesture()
            .onChanged { value in
                guard isLayoutEditing else { return }
                if dragStartOffset == .zero {
                    dragStartOffset = offset.wrappedValue
                }
                let rawTranslation = CGSize(
                    width: dragStartOffset.width + value.translation.width,
                    height: dragStartOffset.height + value.translation.height
                )
                let snapped = snapToGrid(rawTranslation)
                withAnimation(.interactiveSpring(response: 0.25, dampingFraction: 0.75)) {
                    offset.wrappedValue = snapped
                }
            }
            .onEnded { _ in
                dragStartOffset = .zero
            }
    }

    private func snapToGrid(_ translation: CGSize) -> CGSize {
        let step = CGFloat(gridSize)
        let snappedX = (translation.width / step).rounded() * step
        let snappedY = (translation.height / step).rounded() * step
        return CGSize(width: snappedX, height: snappedY)
    }

    private func backgroundLayer(_ theme: AppTheme) -> some View {
        WorkspaceBackgroundView(mode: currentMode, url: activeURL, theme: theme)
            .id(currentMode.rawValue)
            .ignoresSafeArea()
            .animation(.easeInOut(duration: 0.4), value: activePath)
            .animation(.easeInOut(duration: 0.25), value: currentMode)
    }

    private func tintLayer(_ theme: AppTheme) -> some View {
        Rectangle()
            .fill(theme.wallpaperTint)
            .opacity(theme.tintsBackground ? 1 : 0)
            .ignoresSafeArea()
            .allowsHitTesting(false)
            .animation(.easeInOut(duration: 0.25), value: theme)
    }

     private var chromeLayer: some View {
        VStack(spacing: 0) {
            HStack(alignment: .top, spacing: 18) {
                if currentMode != .ambient && homeShowQuote {
                    QuoteWidget()
                        .transition(.move(edge: .top).combined(with: .opacity))
                }
                Spacer(minLength: 24)
                if currentMode != .ambient && homeShowClock {
                    HeaderClockWidget()
                        .transition(.move(edge: .top).combined(with: .opacity))
                }
            }
            .padding(.horizontal, 28)
            .padding(.top, 8)
            Spacer()

            HStack(spacing: 12) {
                streakPill
                workspaceModeSelector
                Spacer()
                NavigationBar(active: activeSheet) { item in
                    withAnimation(.smooth(duration: 0.3)) {
                        activeSheet = (activeSheet == item) ? nil : item
                    }
                }
                miniWidgetLauncherButton
                zenButton
                layoutEditToggleButton
            }
        }
        .padding(24)
    }

    private var miniWidgetLauncherButton: some View {
        Button {
            openWindow(id: "miniTimer")
            NSApp.activate(ignoringOtherApps: true)
        } label: {
            Label("Widget", systemImage: "pip")
                .font(.system(size: 12, weight: .semibold, design: .rounded))
                .padding(.horizontal, 13)
                .frame(height: 40)
        }
        .buttonStyle(.plain)
        .focusable(false)
        .glassCapsule()
        .keyboardShortcut("w", modifiers: [.command, .option])
        .help("Open Mini Timer Widget (⌘⌥W)")
    }

    private var zenButton: some View {
        Button {
            withAnimation(.snappy) { isZenMode.toggle() }
        } label: {
            Image(systemName: "arrow.up.left.and.arrow.down.right")
                .font(.system(size: 14, weight: .semibold))
                .frame(width: 40, height: 40)
        }
        .buttonStyle(.plain)
        .keyboardShortcut("z", modifiers: [])
        .glassCapsule()
        .help("Zen Mode (Z)")
    }

    private var streakPill: some View {
        let streak = stats.currentStreak
        let helpText: String = {
            if streak == 0 {
                return "No focus activity yet. Complete a round to start your streak!"
            }
            let todayHasActivity = stats.today.hasFocusActivity
            if todayHasActivity {
                return "You're on a \(streak)-day streak. Keep it going!"
            } else {
                return "Your \(streak)-day streak is from yesterday. Complete a round today to extend it!"
            }
        }()

        return HStack(spacing: 6) {
            Text("🔥")
            Text("\(streak)")
                .font(.system(size: 13, weight: .bold, design: .rounded))
                .monospacedDigit()
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .glassCapsule()
        .focusable(false)
        .help(helpText)
    }

    private var workspaceModeSelector: some View {
        HStack(spacing: 4) {
            ForEach(WorkspaceMode.allCases) { mode in
                Button {
                    withAnimation(.snappy) { currentMode = mode }
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: mode.symbol)
                            .font(.system(size: 14, weight: .semibold))
                        if currentMode == mode {
                            Text(mode.title)
                                .font(.system(size: 13, weight: .semibold, design: .rounded))
                        }
                    }
                    .padding(.horizontal, currentMode == mode ? 14 : 10)
                    .frame(height: 36)
                    .background {
                        if currentMode == mode {
                            Capsule().fill(theme.accent.opacity(0.38))
                                .overlay(Capsule().strokeBorder(.white.opacity(0.25), lineWidth: 1))
                        }
                    }
                    .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .focusable(false)
                .keyboardShortcut(mode.shortcut, modifiers: [.command, .option])
                .help("\(mode.title) Mode (⌘⌥\(mode.shortcutLabel))")
            }
        }
        .padding(4)
        .glassCapsule()
    }

    private var layoutEditToggleButton: some View {
        Button {
            withAnimation(.snappy) {
                isLayoutEditing.toggle()
                if !isLayoutEditing { NSSound.beep() }
            }
        } label: {
            Image(systemName: isLayoutEditing ? "lock.open.trianglebadge.exclamationmark.fill" : "lock.fill")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(isLayoutEditing ? .orange : .secondary)
                .frame(width: 40, height: 40)
                .background {
                    if isLayoutEditing {
                        Circle().fill(.orange.opacity(0.25))
                    }
                }
        }
        .buttonStyle(.plain)
        .focusable(false)
        .glassCapsule()
        .keyboardShortcut("l", modifiers: [.command, .option])
        .help(isLayoutEditing ? "Lock Layout (⌘⌥L)" : "Unlock & Snap Layout (⌘⌥L)")
    }

    @ViewBuilder
    private var modalLayer: some View {
        if let sheet = activeSheet {
            ZStack {
                Color.black.opacity(sheet == .settings ? 0.025 : 0.22)
                    .ignoresSafeArea()
                    .contentShape(Rectangle())
                    .onTapGesture {
                        withAnimation(.smooth(duration: 0.3)) { activeSheet = nil }
                    }

                ModalContainer(
                    sheet: sheet,
                    onClose: {
                        withAnimation(.smooth(duration: 0.3)) { activeSheet = nil }
                    },
                    content: {
                        sheetBody(sheet)
                    }
                )
                .frame(maxWidth: sheet.size.width, maxHeight: sheet.size.height)
                .padding(40)
            }
            .transition(.opacity)
            .zIndex(10)
        }
    }

    @ViewBuilder
    private func sheetBody(_ sheet: ActiveSheet) -> some View {
        switch sheet {
        case .todo: TodoView()
        case .notes: NotepadView()
        case .stats: StatsView()
        case .settings: SettingsView(currentWorkspaceMode: $currentMode)
        }
    }

    private func loadWallpaperLuminance() {
        guard let url = activeURL, let image = NSImage(contentsOf: url) else {
            wallpaperLuminance = 0.25
            return
        }
        wallpaperLuminance = image.averageLuminance() ?? 0.25
    }
}

// MARK: - Mini Timer View (Spotify Style Widget)

struct MiniTimerView: View {
    @Environment(TimerModel.self) private var timer
    @Environment(TodoStore.self) private var todos
    @Environment(\.appTheme) private var theme
    @Environment(\.dismissWindow) private var dismissWindow

    @AppStorage(Pref.miniTimerShowMode) private var showMode = true
    @AppStorage(Pref.miniTimerShowProgress) private var showProgress = true
    @AppStorage(Pref.miniTimerShowControls) private var showControls = true
    @AppStorage(Pref.miniTimerShowTask) private var showTask = true
    @AppStorage(Pref.miniTimerAlwaysOnTop) private var alwaysOnTop = true
    @AppStorage(Pref.miniTimerScale) private var scale = 1.0
    @AppStorage(Pref.miniTimerOpacity) private var opacity = 1.0

    private var activeTaskTitle: String? {
        (todos.activeMIT ?? todos.items.first(where: { !$0.isDone }))?.title
    }

    var body: some View {
        VStack(spacing: 9) {
            HStack(spacing: 8) {
                Label("STWDY", systemImage: "timer")
                    .font(.system(size: 9, weight: .heavy, design: .rounded))
                    .tracking(1.2)
                    .foregroundStyle(.white.opacity(0.58))
                Spacer(minLength: 8)
                Button {
                    MiniWidgetWindowController.minimize()
                } label: {
                    Image(systemName: "minus")
                        .font(.system(size: 11, weight: .bold))
                        .frame(width: 25, height: 22)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .foregroundStyle(.white.opacity(0.68))
                .keyboardShortcut("m", modifiers: .command)
                .help("Minimize widget to Dock (⌘M)")

                Button {
                    dismissWindow(id: "miniTimer")
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 10, weight: .bold))
                        .frame(width: 25, height: 22)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .foregroundStyle(.white.opacity(0.68))
                .keyboardShortcut("w", modifiers: [.command, .shift])
                .help("Close widget (⌘⇧W)")
            }

            HStack(spacing: 14) {
                VStack(alignment: .leading, spacing: 4) {
                    if showMode {
                        HStack(spacing: 6) {
                            Circle()
                                .fill(timer.mode.tint)
                                .frame(width: 7, height: 7)
                                .opacity(timer.isRunning ? 1 : 0.35)
                            Text(timer.mode.title.uppercased())
                                .font(.system(size: 9, weight: .bold, design: .rounded))
                                .tracking(1.1)
                                .foregroundStyle(.white.opacity(0.68))
                        }
                    }

                    Text(timer.display)
                        .font(.system(size: 27, weight: .semibold, design: .rounded).monospacedDigit())
                        .foregroundStyle(.white)
                        .contentTransition(.numericText())

                    if showTask, let activeTaskTitle {
                        Text(activeTaskTitle)
                            .font(.system(size: 10, weight: .medium, design: .rounded))
                            .foregroundStyle(.white.opacity(0.62))
                            .lineLimit(1)
                            .frame(maxWidth: 150, alignment: .leading)
                    }
                }

                Spacer(minLength: 0)

                if showControls {
                    HStack(spacing: 11) {
                        Button { timer.reset() } label: {
                            Image(systemName: "arrow.counterclockwise")
                                .font(.system(size: 12, weight: .semibold))
                        }
                        .buttonStyle(.plain)
                        .foregroundStyle(.white.opacity(0.55))
                        .help("Reset timer (⌘R in the main window)")

                        Button { timer.toggle() } label: {
                            Image(systemName: timer.isRunning ? "pause.fill" : "play.fill")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(.white)
                                .frame(width: 36, height: 36)
                                .background(timer.mode.tint, in: Circle())
                                .shadow(color: timer.mode.tint.opacity(0.4), radius: 6, y: 3)
                        }
                        .buttonStyle(.plain)
                        .help(timer.isRunning ? "Pause timer" : "Start timer")

                        Button { timer.skipToNext() } label: {
                            Image(systemName: "forward.fill")
                                .font(.system(size: 12, weight: .semibold))
                        }
                        .buttonStyle(.plain)
                        .foregroundStyle(.white.opacity(0.55))
                        .help("Skip to next phase")
                    }
                }
            }

            if showProgress {
                GeometryReader { proxy in
                    ZStack(alignment: .leading) {
                        Capsule().fill(.white.opacity(0.14))
                        Capsule()
                            .fill(timer.mode.tint.gradient)
                            .frame(width: max(3, proxy.size.width * timer.progress))
                            .animation(.linear(duration: 0.25), value: timer.progress)
                    }
                }
                .frame(height: 3)
            }
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 11)
        .frame(width: showControls ? 292 : 205)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .strokeBorder(.white.opacity(0.16), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.3), radius: 15, y: 8)
        .environment(\.colorScheme, .dark)
        .scaleEffect(scale)
        .opacity(opacity)
        .background(
            WindowAccessor { window in
                window.identifier = MiniWidgetWindowController.windowIdentifier
                window.level = alwaysOnTop ? .floating : .normal
                window.isMovableByWindowBackground = true
                window.backgroundColor = .clear
                window.isOpaque = false
                window.hasShadow = false
                window.titlebarAppearsTransparent = true
                window.standardWindowButton(.closeButton)?.isHidden = true
                window.standardWindowButton(.miniaturizeButton)?.isHidden = true
                window.standardWindowButton(.zoomButton)?.isHidden = true
            }
        )
        .focusable(false)
    }
}

@MainActor
enum MiniWidgetWindowController {
    static let windowIdentifier = NSUserInterfaceItemIdentifier("stwdy.miniTimer")

    static func minimize() {
        guard let window = NSApp.windows.first(where: { $0.identifier == windowIdentifier }) else { return }
        window.miniaturize(nil)
    }

    static func moveToDefaultPosition() {
        guard let window = NSApp.windows.first(where: { $0.identifier == windowIdentifier }),
              let screen = window.screen ?? NSScreen.main else { return }
        let visible = screen.visibleFrame
        let origin = NSPoint(x: visible.maxX - window.frame.width - 24,
                             y: visible.maxY - window.frame.height - 24)
        window.setFrameOrigin(origin)
    }
}

// Helper to set NSWindow properties
struct WindowAccessor: NSViewRepresentable {
    var callback: (NSWindow) -> Void
    
    func makeNSView(context: Context) -> NSView {
        let view = NSView()
        DispatchQueue.main.async {
            if let window = view.window {
                callback(window)
            }
        }
        return view
    }
    
    func updateNSView(_ nsView: NSView, context: Context) {
        if let window = nsView.window {
            callback(window)
        } else {
            DispatchQueue.main.async {
                if let window = nsView.window { callback(window) }
            }
        }
    }
}

// MARK: - Home & Ambient Dashboards

struct HomeDashboardView: View {
    @Environment(TodoStore.self) private var todos
    @Environment(StatsStore.self) private var stats
    @Environment(\.appTheme) private var theme

    @AppStorage(Pref.homeShowRing) private var homeShowRing = true
    @AppStorage(Pref.homeGreetingText) private var homeGreetingText = "Ready to enter the flow."
    @AppStorage(Pref.homeRingScale) private var homeRingScale = 1.0

    private let dailyGoalRounds = 4

    var body: some View {
        VStack(spacing: 20) {
            if homeShowRing {
                ZStack {
                    Circle()
                        .stroke(Color.white.opacity(0.12), lineWidth: 8)
                        .frame(width: 88, height: 88)
                    Circle()
                        .trim(from: 0, to: min(CGFloat(stats.today.focusRounds) / CGFloat(dailyGoalRounds), 1.0))
                        .stroke(theme.accent.gradient, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                        .frame(width: 88, height: 88)
                        .rotationEffect(.degrees(-90))
                        .animation(.snappy, value: stats.today.focusRounds)

                    VStack(spacing: 2) {
                        Text("\(stats.today.focusRounds)/\(dailyGoalRounds)")
                            .font(.system(size: 18, weight: .bold, design: .rounded))
                        Text("ROUNDS")
                            .font(.system(size: 8, weight: .heavy))
                            .foregroundStyle(.secondary)
                    }
                }
                .scaleEffect(homeRingScale)
                .transition(.scale.combined(with: .opacity))
            }

            Text(homeGreetingText)
                .font(.system(size: 38, weight: .bold, design: .rounded))
                .shadow(color: .black.opacity(0.3), radius: 8, y: 3)
                .foregroundStyle(.white)

            if let activeTask = todos.activeMIT ?? todos.items.first(where: { !$0.isDone }) {
                HStack(spacing: 8) {
                    Image(systemName: activeTask.isMIT ? "star.fill" : "arrow.right.circle.fill")
                        .foregroundStyle(activeTask.isMIT ? .yellow : theme.accent)
                    Text(activeTask.title)
                        .font(.system(size: 16, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .glassCapsule()
            } else {
                Text("All tasks cleared. Ready for your next focus round.")
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .glassCapsule()
                    .foregroundStyle(.white.opacity(0.7))
            }
        }
        .focusable(false)
        .animation(.snappy, value: homeShowRing)
        .animation(.snappy, value: homeRingScale)
    }
}

struct AmbientClockView: View {
    @Environment(\.appTheme) private var theme

    @AppStorage(Pref.clockFontFamily) private var clockFontFamilyRaw = CustomFontOption.system.rawValue
    @AppStorage(Pref.clockUses24Hour) private var uses24Hour = true
    @AppStorage(Pref.ambientShowDate) private var showDate = true
    @AppStorage(Pref.ambientShowSeconds) private var showSeconds = false
    @AppStorage(Pref.ambientShowGreeting) private var showGreeting = true
    @AppStorage(Pref.ambientShowQuote) private var showQuote = false
    @AppStorage(Pref.ambientShowFocusLabel) private var showFocusLabel = true
    @AppStorage(Pref.ambientClockStyle) private var clockStyle = "Glass"
    @AppStorage(Pref.ambientClockAlignment) private var alignment = "Center"
    @AppStorage(Pref.ambientClockSize) private var clockSize = 112.0
    @AppStorage(Pref.ambientWidgetScale) private var widgetScale = 1.0
    @AppStorage(Pref.ambientWidgetOpacity) private var widgetOpacity = 0.82
    @AppStorage(Pref.ambientDateStyle) private var dateStyle = "Full"

    private var fontOption: CustomFontOption { CustomFontOption(rawValue: clockFontFamilyRaw) ?? .system }

    private func greeting(_ date: Date) -> String {
        switch Calendar.current.component(.hour, from: date) {
        case 5..<12: return "Good morning"
        case 12..<17: return "Good afternoon"
        case 17..<22: return "Good evening"
        default: return "Welcome back"
        }
    }

    var body: some View {
        TimelineView(.periodic(from: .now, by: showSeconds ? 1 : 30)) { timeline in
            let date = timeline.date
            let locale = Locale(identifier: uses24Hour ? "en_GB" : "en_US")
            let timeStyle = Date.FormatStyle(date: .omitted, time: showSeconds ? .complete : .shortened).locale(locale)
            let timeString = date.formatted(timeStyle)
            let dateString: String = {
                switch dateStyle {
                case "Compact": return date.formatted(.dateTime.weekday(.abbreviated).month(.abbreviated).day())
                case "Numeric": return date.formatted(.dateTime.year().month(.twoDigits).day(.twoDigits))
                default: return date.formatted(.dateTime.weekday(.wide).month(.wide).day().year())
                }
            }()
            GeometryReader { proxy in
                let h: HorizontalAlignment = alignment == "Left" ? .leading : (alignment == "Right" ? .trailing : .center)
                VStack {
                    Spacer(minLength: 30)
                    HStack {
                        if alignment != "Left" { Spacer(minLength: 0) }
                        VStack(alignment: h, spacing: 12) {
                            if showGreeting {
                                Text(greeting(date).uppercased()).font(.system(size: 12, weight: .semibold, design: .rounded)).tracking(3).foregroundStyle(.white.opacity(0.7))
                            }
                            Text(timeString).font(fontOption.font(size: CGFloat(clockSize), weight: .ultraLight)).monospacedDigit().lineLimit(1).minimumScaleFactor(0.5).contentTransition(.numericText(countsDown: false)).animation(.snappy, value: timeString).foregroundStyle(.white)
                            if showDate { Text(dateString).font(.system(size: 14, weight: .medium, design: .rounded)).foregroundStyle(.white.opacity(0.7)) }
                            if showFocusLabel {
                                Label("MAKE SPACE FOR WHAT MATTERS", systemImage: "sparkle").font(.system(size: 10, weight: .semibold, design: .rounded)).tracking(1.4).foregroundStyle(.white.opacity(0.7)).padding(.top, 6)
                            }
                            if showQuote {
                                Text("“Small steps every day add up to remarkable results.”").font(.system(size: 13, design: .serif)).italic().foregroundStyle(.white.opacity(0.7)).multilineTextAlignment(alignment == "Left" ? .leading : (alignment == "Right" ? .trailing : .center)).frame(maxWidth: 420)
                            }
                        }
                        .padding(.horizontal, clockStyle == "Minimal" ? 12 : 34)
                        .padding(.vertical, clockStyle == "Minimal" ? 12 : 26)
                        .frame(maxWidth: 780, alignment: alignment == "Left" ? .leading : (alignment == "Right" ? .trailing : .center))
                        .background {
                            if clockStyle == "Glass" {
                                RoundedRectangle(cornerRadius: 34, style: .continuous).fill(.ultraThinMaterial)
                                    .overlay { RoundedRectangle(cornerRadius: 34, style: .continuous).strokeBorder(.white.opacity(0.16), lineWidth: 1) }
                                    .shadow(color: .black.opacity(0.12), radius: 28, y: 12)
                            }
                        }
                        .opacity(widgetOpacity)
                        .scaleEffect(widgetScale)
                        if alignment != "Right" { Spacer(minLength: 0) }
                    }
                    Spacer(minLength: 30)
                }
                .frame(width: proxy.size.width, height: proxy.size.height)
                .padding(.horizontal, 44)
            }
        }
        .focusable(false)
    }
}

// MARK: - Modals, Navigation & Backdrop

struct DefaultBackdrop: View {
    let theme: AppTheme

    private var lift: Double { theme.isDark ? 0 : 0.30 }

    private var gradientColors: [Color] {
        if theme.tintsBackground {
            let s = max(theme.saturation, 0.15)
            return [
                theme.color(hueOffset: 0, saturation: s, brightness: 0.30 + lift),
                theme.color(hueOffset: 40, saturation: s, brightness: 0.38 + lift),
                theme.color(hueOffset: 90, saturation: s * 0.9, brightness: 0.55 + lift)
            ]
        }
        return [
            Color(red: 0.10, green: 0.14, blue: 0.32),
            Color(red: 0.35, green: 0.18, blue: 0.46),
            Color(red: 0.85, green: 0.42, blue: 0.45)
        ]
    }

    private var blobColors: [Color] {
        if theme.tintsBackground {
            let s = max(theme.saturation, 0.25)
            return [
                theme.color(hueOffset: -30, saturation: s, brightness: 0.95).opacity(0.45),
                theme.color(hueOffset: 50, saturation: s, brightness: 0.95).opacity(0.40),
                theme.color(hueOffset: 110, saturation: s, brightness: 0.90).opacity(0.50)
            ]
        }
        return [Color.cyan.opacity(0.45), Color.pink.opacity(0.40), Color.indigo.opacity(0.50)]
    }

    var body: some View {
        ZStack {
            LinearGradient(colors: gradientColors, startPoint: .topLeading, endPoint: .bottomTrailing)
            Circle().fill(blobColors[0]).frame(width: 420, height: 420)
                .blur(radius: 90).offset(x: -260, y: -180)
            Circle().fill(blobColors[1]).frame(width: 480, height: 480)
                .blur(radius: 110).offset(x: 300, y: 220)
            Circle().fill(blobColors[2]).frame(width: 360, height: 360)
                .blur(radius: 100).offset(x: 240, y: -220)
        }
    }
}

struct ModalContainer: View {
    let sheet: ActiveSheet
    let onClose: () -> Void
    let content: AnyView
    @AppStorage(Pref.settingsLivePreview) private var settingsLivePreview = true
    @AppStorage(Pref.settingsPanelOpacity) private var settingsPanelOpacity = 0.66

    init(sheet: ActiveSheet, onClose: @escaping () -> Void, @ViewBuilder content: () -> some View) {
        self.sheet = sheet
        self.onClose = onClose
        self.content = AnyView(content())
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                Image(systemName: sheet.symbol)
                    .font(.title3.weight(.semibold))
                Text(sheet.title)
                    .font(.system(.title2, design: .rounded, weight: .semibold))
                Spacer()
                Button(action: onClose) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title2)
                        .symbolRenderingMode(.hierarchical)
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
                .focusable(false)
                .keyboardShortcut(.cancelAction)
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 18)

            Divider().opacity(0.3)
            content
        }
        .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
        .glassPanel(
            sheet == .settings ? .ultraThinMaterial : .thickMaterial,
            cornerRadius: 32,
            surfaceOpacity: sheet == .settings && settingsLivePreview ? settingsPanelOpacity : 1
        )
        .focusable(false)
    }
}

struct NavigationBar: View {
    let active: ActiveSheet?
    let onSelect: (ActiveSheet) -> Void

    var body: some View {
        HStack(spacing: 6) {
            ForEach(ActiveSheet.allCases) { item in
                NavButton(item: item, isActive: active == item) {
                    onSelect(item)
                }
            }
        }
        .padding(8)
        .glassPanel(.ultraThinMaterial, cornerRadius: 32)
        .focusable(false)
    }
}

struct NavButton: View {
    let item: ActiveSheet
    let isActive: Bool
    let action: () -> Void

    @Environment(\.appTheme) private var theme
    @AppStorage(Pref.dockTextSize) private var dockTextSize = 11.0
    @State private var isHovering = false

    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: item.symbol)
                    .font(.system(size: 18, weight: .semibold))
                Text(item.title)
                    .font(.system(size: dockTextSize, weight: .medium, design: .rounded))
            }
            .frame(width: 80, height: 54)
            .background {
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(isActive ? theme.accent.opacity(0.38) : (isHovering ? Color.white.opacity(0.14) : Color.clear))
            }
            .contentShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        }
        .buttonStyle(.plain)
        .focusable(false)
        .keyboardShortcut(item.shortcut, modifiers: .command)
        .onHover { isHovering = $0 }
        .animation(.easeOut(duration: 0.15), value: isHovering)
    }
}

// MARK: - Quote Widget

struct QuoteWidget: View {
    @AppStorage(Pref.widgetTextSize) private var widgetTextSize = 14.0
    @AppStorage(Pref.widgetScale) private var widgetScale = 1.0
    @AppStorage(Pref.quoteInterval) private var intervalSeconds = 15.0
    @State private var index = Int.random(in: 0..<Quote.all.count)

    var body: some View {
        let quote = Quote.all[index]
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: "quote.opening")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(.white.opacity(0.7))
                Text("A THOUGHT TO KEEP")
                    .font(.system(size: 9, weight: .bold, design: .rounded))
                    .tracking(1.2)
                    .foregroundStyle(.white.opacity(0.7))
                Spacer(minLength: 8)
                Button {
                    advance()
                } label: {
                    Image(systemName: "arrow.triangle.2.circlepath")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.7))
                        .frame(width: 26, height: 26)
                        .background(.white.opacity(0.08), in: Circle())
                }
                .buttonStyle(.plain)
                .focusable(false)
                .help("Show another quote")
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("“\(quote.text)”")
                    .font(.system(size: widgetTextSize, weight: .medium, design: .serif))
                    .italic()
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .foregroundStyle(.white)
                Text("— \(quote.author)")
                    .font(.system(size: max(9, widgetTextSize * 0.78), weight: .semibold, design: .rounded))
                    .foregroundStyle(.white.opacity(0.7))
            }
            .id(index)
            .transition(.opacity.combined(with: .offset(y: 5)))
        }
        .frame(width: 320, alignment: .leading)
        .padding(.horizontal, 17)
        .padding(.vertical, 14)
        .glassPanel(.ultraThinMaterial, cornerRadius: 22)
        .scaleEffect(widgetScale, anchor: .topLeading)
        .task(id: intervalSeconds) {
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(max(1, intervalSeconds)))
                if Task.isCancelled { break }
                advance()
            }
        }
    }

    private func advance() {
        withAnimation(.spring(response: 0.48, dampingFraction: 0.82)) {
            index = (index + 1) % Quote.all.count
        }
    }
}

// MARK: - Header Clock

struct HeaderClockWidget: View {
    @AppStorage(Pref.widgetTextSize) private var widgetTextSize = 14.0
    @AppStorage(Pref.widgetScale) private var widgetScale = 1.0
    @AppStorage(Pref.clockUses24Hour) private var uses24Hour = true

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { timeline in
            let locale = Locale(identifier: uses24Hour ? "en_GB" : "en_US")
            let style = Date.FormatStyle(date: .omitted, time: .shortened).locale(locale)
            VStack(alignment: .trailing, spacing: 5) {
                HStack(spacing: 7) {
                    Circle()
                        .fill(Color.green.opacity(0.9))
                        .frame(width: 6, height: 6)
                    Text("LOCAL TIME")
                        .font(.system(size: 9, weight: .bold, design: .rounded))
                        .tracking(1.2)
                        .foregroundStyle(.white.opacity(0.7))
                }
                Text(timeline.date.formatted(style))
                    .font(.system(size: widgetTextSize * 2.0, weight: .light, design: .rounded))
                    .monospacedDigit()
                    .contentTransition(.numericText())
                    .animation(.easeInOut(duration: 0.25), value: timeline.date)
                    .foregroundStyle(.white)
                Text(timeline.date.formatted(.dateTime.weekday(.wide).month(.abbreviated).day()))
                    .font(.system(size: max(9, widgetTextSize * 0.78), weight: .medium, design: .rounded))
                    .foregroundStyle(.white.opacity(0.7))
            }
            .frame(minWidth: 150, alignment: .trailing)
            .padding(.horizontal, 18)
            .padding(.vertical, 13)
            .glassPanel(.ultraThinMaterial, cornerRadius: 22)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Current local time")
    }
}

struct FocusPanelPresentation: ViewModifier {
    let style: String
    let cornerRadius: CGFloat

    @ViewBuilder
    func body(content: Content) -> some View {
        if style == "Minimal" {
            content
        } else if style == "Outline" {
            content
                .background(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous).fill(Color.black.opacity(0.10)))
                .overlay(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous).strokeBorder(Color.white.opacity(0.25), lineWidth: 1))
                .shadow(color: .black.opacity(0.10), radius: 16, y: 8)
        } else {
            content.glassPanel(cornerRadius: cornerRadius)
        }
    }
}

// MARK: - TimerView

struct TimerView: View {
    var onOpenTasks: (() -> Void)? = nil

    @Environment(TimerModel.self) private var timer
    @Environment(TodoStore.self) private var todos

    @AppStorage(Pref.roundsBeforeLongBreak) private var roundsBeforeLong = 4
    @AppStorage(Pref.clockFontSize) private var clockFontSize = 144.0
    @AppStorage(Pref.clockFontFamily) private var clockFontFamilyRaw = CustomFontOption.system.rawValue
    @AppStorage(Pref.clockFontWeight) private var clockFontWeightRaw = ClockFontWeightOption.ultraLight.rawValue
    @AppStorage(Pref.dockTextSize) private var dockTextSize = 11.0
    @AppStorage(Pref.selectedPreset) private var selectedPresetID = "pomodoro"

    @AppStorage(Pref.sessionIntention) private var sessionIntention = ""
    @AppStorage(Pref.focusShowIntention) private var focusShowIntention = true
    @AppStorage(Pref.focusShowSmartBreaks) private var focusShowSmartBreaks = true
    @AppStorage(Pref.focusShowQuickAdjustments) private var focusShowQuickAdjustments = true

    @AppStorage(Pref.focusShowTaskPill) private var focusShowTaskPill = true
    @AppStorage(Pref.focusShowProgressBar) private var focusShowProgressBar = true
    @AppStorage(Pref.focusShowRoundDots) private var focusShowRoundDots = true
    @AppStorage(Pref.focusShowModePicker) private var focusShowModePicker = true
    @AppStorage(Pref.focusShowPresetMenu) private var focusShowPresetMenu = true
    @AppStorage(Pref.focusDisplayStyle) private var focusDisplayStyle = "Glass"
    @AppStorage(Pref.focusAlignment) private var focusAlignment = "Center"
    @AppStorage(Pref.focusWidgetScale) private var focusWidgetScale = 1.0
    @AppStorage(Pref.focusWidgetOpacity) private var focusWidgetOpacity = 1.0
    @AppStorage(Pref.focusShowCaption) private var focusShowCaption = true
    @AppStorage(Pref.focusShowElapsed) private var focusShowElapsed = false
    @AppStorage(Pref.focusShowControls) private var focusShowControls = true
    @AppStorage(Pref.focusShowResetButton) private var focusShowResetButton = true
    @AppStorage(Pref.focusShowSkipButton) private var focusShowSkipButton = true

    // These bindings keep the live timer subscribed to the color controls in Settings.
    @AppStorage(Pref.focusTintHue) private var focusTintHue = 10.0
    @AppStorage(Pref.focusTintBrightness) private var focusTintBrightness = 0.62
    @AppStorage(Pref.focusTintSaturation) private var focusTintSaturation = 0.75
    @AppStorage(Pref.shortBreakTintHue) private var shortBreakTintHue = 150.0
    @AppStorage(Pref.shortBreakTintBrightness) private var shortBreakTintBrightness = 0.60
    @AppStorage(Pref.shortBreakTintSaturation) private var shortBreakTintSaturation = 0.70
    @AppStorage(Pref.longBreakTintHue) private var longBreakTintHue = 215.0
    @AppStorage(Pref.longBreakTintBrightness) private var longBreakTintBrightness = 0.64
    @AppStorage(Pref.longBreakTintSaturation) private var longBreakTintSaturation = 0.75

    @AppStorage(Pref.timerCornerRadius) private var timerCornerRadius = 44.0
    @AppStorage(Pref.cardPaddingHorizontal) private var cardPaddingH = 56.0
    @AppStorage(Pref.cardPaddingVertical) private var cardPaddingV = 40.0
    @AppStorage(Pref.progressBarThickness) private var barThickness = 8.0

    @State private var pulse = false

    private var fontOption: CustomFontOption { CustomFontOption(rawValue: clockFontFamilyRaw) ?? .system }
    private var fontWeight: Font.Weight { ClockFontWeightOption(rawValue: clockFontWeightRaw)?.fontWeight ?? .ultraLight }

    private var activeTask: TodoItem? {
        todos.activeMIT ?? todos.items.first(where: { !$0.isDone })
    }

    private func tint(for mode: TimerMode) -> Color {
        switch mode {
        case .focus:
            return TimerMode.absoluteBrightnessColor(hue: focusTintHue, saturation: focusTintSaturation, brightness: focusTintBrightness)
        case .shortBreak:
            return TimerMode.absoluteBrightnessColor(hue: shortBreakTintHue, saturation: shortBreakTintSaturation, brightness: shortBreakTintBrightness)
        case .longBreak:
            return TimerMode.absoluteBrightnessColor(hue: longBreakTintHue, saturation: longBreakTintSaturation, brightness: longBreakTintBrightness)
        }
    }

    private var timerTint: Color { tint(for: timer.mode) }

    var body: some View {
        VStack(alignment: focusAlignment == "Left" ? .leading : (focusAlignment == "Right" ? .trailing : .center), spacing: 20) {
            if focusShowPresetMenu {
                HStack {
                    Text("Stwdy")
                        .font(.system(size: dockTextSize + 3, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.7))
                    Spacer()
                    presetMenu
                }
            }

            if focusShowModePicker {
                modePicker
                    .frame(maxWidth: .infinity, alignment: focusAlignment == "Left" ? .leading : (focusAlignment == "Right" ? .trailing : .center))
            }

            if focusShowCaption {
                Text(timer.mode.title.uppercased())
                    .font(.system(size: 10, weight: .heavy, design: .rounded))
                    .tracking(2.8)
                    .foregroundStyle(timerTint.opacity(0.85))
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }

            Text(timer.display)
                .font(fontOption.font(size: CGFloat(clockFontSize), weight: fontWeight))
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.35)
                .shadow(color: timerTint.opacity(timer.isRunning ? 0.4 : 0.15), radius: timer.isRunning ? 15 : 8, y: 2)
                .contentTransition(.numericText(countsDown: true))
                .animation(.snappy, value: timer.remaining)
                .foregroundStyle(timerTint)
                .scaleEffect(pulse ? 1.02 : 1.0)
                .animation(timer.isRunning ? .easeInOut(duration: 1.5).repeatForever(autoreverses: true) : .default, value: pulse)
                .onAppear { pulse = true }
                .onChange(of: timer.isRunning) { _, running in
                    if running { pulse = true } else { pulse = false }
                }

            if focusShowElapsed {
                let elapsed = max(timer.total - timer.remaining, 0)
                Text("ELAPSED  \(String(format: "%02d:%02d", elapsed / 60, elapsed % 60))")
                    .font(.system(size: 10, weight: .semibold, design: .monospaced))
                    .tracking(1.2)
                    .foregroundStyle(.white.opacity(0.52))
                    .monospacedDigit()
                    .transition(.opacity)
            }

            if focusShowIntention {
                TextField("What is your intention for this block?", text: $sessionIntention)
                    .textFieldStyle(.plain)
                    .font(.system(size: dockTextSize + 1, weight: .medium, design: .rounded))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .glassCapsule()
                    .foregroundStyle(.white.opacity(0.7))
                    .frame(maxWidth: 320)
                    .transition(.scale.combined(with: .opacity))
            }

            if focusShowTaskPill {
                taskPillButton
            }

            if focusShowProgressBar {
                progressBar
            }

            if focusShowControls {
                controls
                    .frame(maxWidth: .infinity, alignment: focusAlignment == "Left" ? .leading : (focusAlignment == "Right" ? .trailing : .center))
            }

            if focusShowSmartBreaks && timer.mode != .focus {
                Text("Break Idea: \(timer.breakSuggestion)")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(.white.opacity(0.7))
                    .padding(.top, -6)
                    .transition(.opacity)
            }

            if focusShowQuickAdjustments {
                quickAdjustmentChips
                    .transition(.opacity)
            }

            if focusShowRoundDots {
                roundDots
            }
        }
        .padding(.horizontal, CGFloat(cardPaddingH))
        .padding(.vertical, CGFloat(cardPaddingV))
        .modifier(FocusPanelPresentation(style: focusDisplayStyle, cornerRadius: CGFloat(timerCornerRadius)))
        .padding(.horizontal, 40)
        .frame(maxWidth: focusAlignment == "Center" ? nil : 820, alignment: focusAlignment == "Left" ? .leading : (focusAlignment == "Right" ? .trailing : .center))
        .scaleEffect(focusWidgetScale)
        .opacity(focusWidgetOpacity)
        .focusable(false)
        .animation(.snappy, value: focusShowIntention)
        .animation(.snappy, value: focusShowSmartBreaks)
        .animation(.snappy, value: focusShowQuickAdjustments)
        .animation(.snappy, value: focusShowTaskPill)
        .animation(.snappy, value: focusShowProgressBar)
        .animation(.snappy, value: focusShowRoundDots)
        .animation(.snappy, value: focusShowModePicker)
        .animation(.snappy, value: focusShowPresetMenu)
        .animation(.snappy, value: focusShowCaption)
        .animation(.snappy, value: focusShowElapsed)
        .animation(.snappy, value: focusShowControls)
        .animation(.snappy, value: focusWidgetScale)
        .animation(.snappy, value: focusWidgetOpacity)
    }

    private var taskPillButton: some View {
        Button {
            if let task = activeTask {
                withAnimation(.snappy) {
                    _ = todos.toggle(task.id)
                }
            } else {
                onOpenTasks?()
            }
        } label: {
            HStack(spacing: 8) {
                if let task = activeTask {
                    Image(systemName: task.isMIT ? "star.fill" : "circle")
                        .foregroundStyle(task.isMIT ? .yellow : timerTint)
                    Text("Focusing on: \(task.title)")
                        .lineLimit(1)
                } else {
                    Image(systemName: "plus.circle")
                    Text("Select or Add Focus Task")
                }
            }
            .font(.system(size: dockTextSize + 2, weight: .medium, design: .rounded))
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .glassCapsule()
            .foregroundStyle(.white.opacity(0.7))
        }
        .buttonStyle(.plain)
    }

    private var presetMenu: some View {
        Menu {
            ForEach(TimerPreset.all) { preset in
                Button(preset.name) {
                    TimerPreset.apply(preset)
                    selectedPresetID = preset.id
                    timer.applySettings()
                    roundsBeforeLong = preset.rounds
                }
            }
        } label: {
            Label(TimerPreset.all.first(where: { $0.id == selectedPresetID })?.name ?? "Presets", systemImage: "slider.horizontal.3")
                .font(.system(size: dockTextSize + 1, weight: .semibold, design: .rounded))
                .padding(8)
                .glassCapsule()
        }
        .menuStyle(.borderlessButton)
        .focusable(false)
    }

    private var modePicker: some View {
        HStack(spacing: 4) {
            ForEach(TimerMode.allCases) { candidate in
                Button {
                    withAnimation(.snappy) { timer.select(candidate) }
                } label: {
                    Text(candidate.title)
                        .font(.system(size: 14, weight: .semibold, design: .rounded))
                        .foregroundStyle(timer.mode == candidate ? Color.white : Color.white.opacity(0.5))
                        .padding(.horizontal, 18)
                        .padding(.vertical, 9)
                        .background {
                            if timer.mode == candidate {
                                Capsule().fill(tint(for: candidate).opacity(0.38))
                                    .overlay(Capsule().strokeBorder(.white.opacity(0.25), lineWidth: 1))
                            }
                        }
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .focusable(false)
            }
        }
        .padding(5)
        .glassCapsule()
    }

    private var progressBar: some View {
        GeometryReader { proxy in
            ZStack(alignment: .leading) {
                Capsule().fill(.white.opacity(0.18))
                Capsule()
                    .fill(timerTint.gradient)
                    .frame(width: max(8, proxy.size.width * timer.progress))
                    .animation(.linear(duration: 0.3), value: timer.progress)
            }
        }
        .frame(height: CGFloat(barThickness))
        .frame(maxWidth: 520)
    }

    private var controls: some View {
        HStack(spacing: 16) {
            Button { timer.toggle() } label: {
                Label(timer.isRunning ? "Pause" : "Start", systemImage: timer.isRunning ? "pause.fill" : "play.fill")
                    .frame(minWidth: 96)
            }
            .buttonStyle(GlassButtonStyle(tint: timerTint))
            .keyboardShortcut(.space, modifiers: [])
            .focusable(false)

            if focusShowResetButton {
                Button { timer.reset() } label: {
                    Label("Reset", systemImage: "arrow.counterclockwise")
                }
                .buttonStyle(GlassButtonStyle())
                .keyboardShortcut("r", modifiers: .command)
                .focusable(false)
            }

            if focusShowSkipButton {
                Button { timer.skipToNext() } label: {
                    Image(systemName: "forward.fill")
                        .font(.body.weight(.semibold))
                        .padding(14)
                }
                .buttonStyle(.plain)
                .glassCapsule()
                .keyboardShortcut("k", modifiers: .command)
                .help("Skip Session (⌘K)")
            }
        }
    }

    private var quickAdjustmentChips: some View {
        HStack(spacing: 8) {
            Button("-1m") { timer.adjustTime(by: -1) }
                .buttonStyle(.plain)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .glassCapsule()
                .font(.caption.bold())

            Button("+5m") { timer.adjustTime(by: 5) }
                .buttonStyle(.plain)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .glassCapsule()
                .font(.caption.bold())

            Button("+15m") { timer.adjustTime(by: 15) }
                .buttonStyle(.plain)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .glassCapsule()
                .font(.caption.bold())
        }
        .foregroundStyle(.white.opacity(0.7))
    }

    private var roundDots: some View {
        HStack(spacing: 8) {
            ForEach(0..<max(2, roundsBeforeLong), id: \.self) { slot in
                Circle()
                    .fill(slot < timer.cycleRounds ? timerTint : Color.white.opacity(0.22))
                    .frame(width: 9, height: 9)
            }
        }
        .animation(.snappy, value: timer.cycleRounds)
        .help("Focus rounds until next long break")
    }
}

// MARK: - TodoView

struct TodoView: View {
    @Environment(TodoStore.self) private var todos
    @Environment(StatsStore.self) private var stats
    @FocusState private var fieldFocused: Bool

    var body: some View {
        @Bindable var store = todos

        VStack(spacing: 14) {
            HStack(spacing: 10) {
                Image(systemName: "plus.circle.fill")
                    .font(.title3)
                    .foregroundStyle(.white.opacity(0.5))
                TextField("Add a task and press Return", text: $store.draft)
                    .textFieldStyle(.plain)
                    .font(.system(size: 15, design: .rounded))
                    .focused($fieldFocused)
                    .onSubmit {
                        withAnimation(.snappy) { _ = store.addDraft() }
                        fieldFocused = true
                    }

                Button {
                    if let clipboard = NSPasteboard.general.string(forType: .string) {
                        withAnimation { store.addMultiple(from: clipboard) }
                    }
                } label: {
                    Image(systemName: "doc.on.clipboard")
                        .foregroundStyle(.white.opacity(0.5))
                }
                .buttonStyle(.plain)
                .help("Paste multiple tasks")
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .glassCapsule()

            if store.items.isEmpty {
                VStack(spacing: 10) {
                    Image(systemName: "tray")
                        .font(.system(size: 38, weight: .light))
                    Text("Nothing here yet")
                        .font(.system(.headline, design: .rounded))
                    Text("Add your first task above.")
                        .font(.subheadline)
                }
                .foregroundStyle(.white.opacity(0.5))
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    LazyVStack(spacing: 8) {
                        ForEach(store.items) { item in
                            HStack(spacing: 12) {
                                Button {
                                    let nowDone = todos.toggle(item.id)
                                    if nowDone { stats.recordTaskCompleted() } else { stats.undoTaskCompleted() }
                                } label: {
                                    Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
                                        .font(.title2)
                                        .foregroundStyle(item.isDone ? Color.green : Color.white.opacity(0.5))
                                }
                                .buttonStyle(.plain)

                                Text(item.title)
                                    .font(.system(size: 15, design: .rounded))
                                    .strikethrough(item.isDone)
                                    .foregroundStyle(item.isDone ? Color.white.opacity(0.5) : Color.white)
                                    .frame(maxWidth: .infinity, alignment: .leading)

                                Button {
                                    todos.setMIT(item.id)
                                } label: {
                                    Image(systemName: item.isMIT ? "star.fill" : "star")
                                        .foregroundStyle(item.isMIT ? Color.yellow : Color.white.opacity(0.2))
                                }
                                .buttonStyle(.plain)
                                .help("Set as Most Important Task")

                                Button {
                                    withAnimation(.snappy) { todos.delete(item.id) }
                                } label: {
                                    Image(systemName: "trash")
                                        .foregroundStyle(.white.opacity(0.5))
                                }
                                .buttonStyle(.plain)
                                .help("Delete task")
                            }
                            .padding(.horizontal, 14)
                            .padding(.vertical, 11)
                            .glassCard(cornerRadius: 16)
                        }
                    }
                    .animation(.snappy, value: store.items)
                }
            }

            HStack {
                Text("\(store.openCount) open · \(store.doneCount) done")
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundStyle(.white.opacity(0.5))
                    .monospacedDigit()
                Spacer()
                Button("Clear Completed") {
                    withAnimation(.snappy) { store.clearCompleted() }
                }
                .buttonStyle(.plain)
                .font(.system(size: 13, weight: .medium, design: .rounded))
                .foregroundStyle(store.doneCount > 0 ? Color.white : Color.white.opacity(0.3))
                .disabled(store.doneCount == 0)
            }
        }
        .padding(20)
        .onAppear { fieldFocused = true }
    }
}

// MARK: - Notepad View

struct NotepadView: View {
    @AppStorage(Pref.notepadText) private var text = ""
    @State private var confirmClear = false

    private var wordCount: Int {
        text.split(whereSeparator: { $0.isWhitespace }).count
    }

    private var characterCount: Int { text.count }

    var body: some View {
        VStack(spacing: 14) {
            ZStack(alignment: .topLeading) {
                TextEditor(text: $text)
                    .font(.system(size: 15, design: .rounded))
                    .scrollContentBackground(.hidden)
                    .padding(12)
                    .foregroundStyle(.white)

                if text.isEmpty {
                    Text("Jot something down…")
                        .font(.system(size: 15, design: .rounded))
                        .foregroundStyle(.white.opacity(0.3))
                        .padding(.horizontal, 18)
                        .padding(.vertical, 20)
                        .allowsHitTesting(false)
                }
            }
            .glassCard(cornerRadius: 18)

            HStack(spacing: 18) {
                Label("\(wordCount) \(wordCount == 1 ? "word" : "words")", systemImage: "textformat.abc")
                Label("\(characterCount) \(characterCount == 1 ? "character" : "characters")", systemImage: "character.cursor.ibeam")
                Spacer()
                Button(role: .destructive) {
                    confirmClear = true
                } label: {
                    Label("Clear", systemImage: "trash")
                }
                .buttonStyle(GlassButtonStyle())
                .controlSize(.small)
                .disabled(text.isEmpty)
            }
            .font(.system(size: 13, weight: .medium, design: .rounded))
            .foregroundStyle(.white.opacity(0.5))
            .monospacedDigit()
        }
        .padding(20)
        .confirmationDialog("Clear your notes?", isPresented: $confirmClear, titleVisibility: .visible) {
            Button("Clear", role: .destructive) { text = "" }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("This removes everything in the notepad.")
        }
    }
}

// MARK: - StatsView

struct StatsView: View {
    @Environment(StatsStore.self) private var stats
    @State private var confirmReset = false

    var body: some View {
        let today = stats.today
        let bars = stats.lastSevenDays()
        let streak = stats.currentStreak

        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Today")
                    .font(.system(.headline, design: .rounded))
                    .foregroundStyle(.white.opacity(0.5))

                LazyVGrid(columns: [GridItem(.adaptive(minimum: 170), spacing: 14)], spacing: 14) {
                    MetricCard(title: "Focus Time", value: DurationFormat.short(today.focusSeconds), symbol: "flame.fill", tint: TimerMode.focus.tint)
                    MetricCard(title: "Tasks Completed", value: "\(today.tasksCompleted)", symbol: "checkmark.circle.fill", tint: .green)
                    MetricCard(title: "Focus Rounds", value: "\(today.focusRounds)", symbol: "target", tint: .orange)
                    MetricCard(title: "Focus Score", value: "\(stats.focusScore)", symbol: "chart.bar.fill", tint: .purple)
                    MetricCard(title: "Break Time", value: DurationFormat.short(today.breakSeconds), symbol: "cup.and.saucer.fill", tint: TimerMode.shortBreak.tint)
                    MetricCard(title: "Current Streak", value: "\(streak) \(streak == 1 ? "day" : "days")", symbol: "bolt.fill", tint: .yellow)
                }

                WeeklyChart(bars: bars)

                HStack {
                    Spacer()
                    Button("Reset All Stats", role: .destructive) { confirmReset = true }
                        .buttonStyle(.plain)
                        .focusable(false)
                        .foregroundStyle(.white.opacity(0.5))
                        .font(.caption)
                }
            }
            .padding(22)
        }
        .confirmationDialog("Reset all statistics?", isPresented: $confirmReset, titleVisibility: .visible) {
            Button("Reset", role: .destructive) { stats.resetAll() }
            Button("Cancel", role: .cancel) {}
        } message: { Text("This permanently deletes your focus history and streak.") }
    }
}

struct MetricCard: View {
    let title: String
    let value: String
    let symbol: String
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: symbol).font(.title3).foregroundStyle(tint)
            Text(value).font(.system(size: 30, weight: .semibold, design: .rounded)).monospacedDigit().foregroundStyle(.white)
            Text(title).font(.subheadline).foregroundStyle(.white.opacity(0.5))
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassCard(cornerRadius: 20)
    }
}

struct WeeklyChart: View {
    let bars: [DayBar]
    private let chartHeight: CGFloat = 160
    private var maxTotal: Int { max(bars.map { $0.stats.focusSeconds + $0.stats.breakSeconds }.max() ?? 0, 1) }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Last 7 Days").font(.system(.headline, design: .rounded)).foregroundStyle(.white.opacity(0.8))
            HStack(alignment: .bottom, spacing: 12) {
                ForEach(bars) { bar in DayBarView(bar: bar, maxTotal: maxTotal, chartHeight: chartHeight) }
            }
        }
        .padding(18)
        .glassCard(cornerRadius: 20)
    }
}

struct DayBarView: View {
    let bar: DayBar
    let maxTotal: Int
    let chartHeight: CGFloat

    private var focusHeight: CGFloat { CGFloat(bar.stats.focusSeconds) / CGFloat(maxTotal) * chartHeight }

    var body: some View {
        VStack(spacing: 8) {
            VStack {
                Spacer()
                RoundedRectangle(cornerRadius: 5, style: .continuous)
                    .fill(TimerMode.focus.tint.gradient)
                    .frame(height: max(focusHeight, 3))
            }
            .frame(height: chartHeight)
            .animation(.snappy, value: bar.stats)

            Text(bar.date.formatted(.dateTime.weekday(.abbreviated)))
                .font(.system(size: 12, weight: bar.isToday ? .bold : .regular, design: .rounded))
                .foregroundStyle(bar.isToday ? Color.white : Color.white.opacity(0.5))
                .padding(.horizontal, 8)
                .padding(.vertical, 3)
                .background {
                    if bar.isToday {
                        Capsule().fill(.white.opacity(0.2))
                    }
                }
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Settings Engine

enum SettingsCategory: String, CaseIterable, Identifiable {
    case appearance, workspaces, productivity, interface, system

    var id: String { rawValue }

    var title: String {
        switch self {
        case .appearance: return "APPEARANCE"
        case .workspaces: return "WORKSPACES"
        case .productivity: return "PRODUCTIVITY"
        case .interface: return "INTERFACE"
        case .system: return "SYSTEM"
        }
    }
}

enum SettingsSection: String, CaseIterable, Identifiable {
    // Kept in a deliberate order so first launch has a predictable, logical sidebar.
    case themes, background, glass, typography, home, focus, ambient, timer, miniWidget, quotes, clock, audio, layout, interface, shortcuts, data

    var id: String { rawValue }

    var category: SettingsCategory {
        switch self {
        case .themes, .background, .glass, .typography: return .appearance
        case .home, .focus, .ambient: return .workspaces
        case .timer, .miniWidget, .quotes, .clock, .audio: return .productivity
        case .layout, .interface: return .interface
        case .shortcuts, .data: return .system
        }
    }

    var title: String {
        switch self {
        case .themes: return "Themes & Colors"
        case .background: return "Backgrounds"
        case .glass: return "Glass & Material"
        case .typography: return "Typography"
        case .home: return "Home Experience"
        case .focus: return "Focus Experience"
        case .ambient: return "Ambient Studio"
        case .timer: return "Focus Timer"
        case .miniWidget: return "Mini Widget"
        case .quotes: return "Quotes"
        case .clock: return "Clock & Time"
        case .audio: return "Audio Alerts"
        case .layout: return "Layout & Grid Snap"
        case .interface: return "Interface & Preview"
        case .shortcuts: return "Info & Shortcuts"
        case .data: return "Data & Reset"
        }
    }

    var symbol: String {
        switch self {
        case .themes: return "paintpalette"
        case .background: return "photo.on.rectangle"
        case .glass: return "slider.horizontal.3"
        case .typography: return "textformat.size"
        case .home: return "house"
        case .focus: return "scope"
        case .ambient: return "moon.stars"
        case .timer: return "timer"
        case .miniWidget: return "pip"
        case .quotes: return "quote.bubble"
        case .clock: return "clock"
        case .audio: return "speaker.wave.2"
        case .layout: return "uiwindow.split.2x1"
        case .interface: return "rectangle.on.rectangle"
        case .shortcuts: return "keyboard"
        case .data: return "externaldrive"
        }
    }
}

struct SettingsView: View {
    @Binding var currentWorkspaceMode: WorkspaceMode
    @Environment(\.appTheme) private var theme
    @AppStorage(Pref.settingsLastSection) private var lastSectionRaw = SettingsSection.themes.rawValue
    @AppStorage("stwdy.settingsOrder") private var settingsOrderRaw: String = ""
    @State private var section: SettingsSection = .themes
    @State private var orderedSections: [SettingsSection] = []

    var body: some View {
        HStack(spacing: 0) {
            sidebar
            Divider().opacity(0.3)
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HStack(alignment: .center) {
                        Text(section.title)
                            .font(.system(size: 24, weight: .semibold, design: .rounded))
                            .foregroundStyle(.white)
                        Spacer()
                        Text(section.category.title)
                            .font(.system(size: 9, weight: .heavy, design: .rounded))
                            .tracking(1.4)
                            .foregroundStyle(.white.opacity(0.35))
                    }

                    switch section {
                    case .themes: ThemeSettingsView()
                    case .background: PerModeBackgroundSettings(activeMode: $currentWorkspaceMode)
                    case .glass: GlassSettingsView()
                    case .typography: TypographySettingsView()
                    case .home: HomeSettingsView()
                    case .focus: FocusSettingsView()
                    case .ambient: AmbientStudioSettingsView()
                    case .timer: TimerSettingsView()
                    case .miniWidget: MiniWidgetSettingsView()
                    case .quotes: QuoteSettingsView()
                    case .clock: ClockSettingsView()
                    case .audio: AudioSettingsView()
                    case .layout: LayoutSnapSettingsView()
                    case .interface: InterfacePreviewSettingsView()
                    case .shortcuts: ShortcutsInfoSettingsView()
                    case .data: DataResetSettingsView()
                    }
                }
                .padding(22)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .focusable(false)
        .onAppear {
            loadOrder()
            if let lastSection = SettingsSection(rawValue: lastSectionRaw) {
                section = lastSection
            }
        }
        .onChange(of: section) { _, newSection in
            lastSectionRaw = newSection.rawValue
        }
    }

    private var sidebar: some View {
        List {
            ForEach(SettingsCategory.allCases) { category in
                Section {
                    ForEach(orderedSections.filter { $0.category == category }) { item in
                        Button {
                            withAnimation(.snappy) { section = item }
                        } label: {
                            Label(item.title, systemImage: item.symbol)
                                .font(.system(size: 13, weight: .medium, design: .rounded))
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, 11)
                                .padding(.vertical, 9)
                                .background {
                                    RoundedRectangle(cornerRadius: 11, style: .continuous)
                                        .fill(section == item ? theme.accent.opacity(0.30) : Color.clear)
                                }
                                .contentShape(RoundedRectangle(cornerRadius: 11, style: .continuous))
                        }
                        .buttonStyle(.plain)
                        .focusable(false)
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 1, leading: 0, bottom: 1, trailing: 0))
                        .listRowBackground(Color.clear)
                    }
                    .onMove { indices, newOffset in
                        moveSections(in: category, from: indices, to: newOffset)
                    }
                } header: {
                    Text(category.title)
                        .font(.system(size: 9, weight: .heavy, design: .rounded))
                        .tracking(1.5)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .listStyle(.sidebar)
        .scrollContentBackground(.hidden)
        .padding(.horizontal, 7)
        .padding(.vertical, 10)
        .frame(width: 230)
        .background(Color.black.opacity(0.05))
    }

    private func loadOrder() {
        let savedRawValues = settingsOrderRaw.split(separator: ",").map(String.init)
        var sections = savedRawValues.compactMap { SettingsSection(rawValue: $0) }
        for item in SettingsSection.allCases where !sections.contains(item) {
            sections.append(item)
        }
        orderedSections = sections
    }

    private func moveSections(in category: SettingsCategory, from indices: IndexSet, to newOffset: Int) {
        let globalIndices = orderedSections.indices.filter { orderedSections[$0].category == category }
        var group = globalIndices.map { orderedSections[$0] }
        group.move(fromOffsets: indices, toOffset: newOffset)
        for (offset, globalIndex) in globalIndices.enumerated() {
            orderedSections[globalIndex] = group[offset]
        }
        settingsOrderRaw = orderedSections.map(\.rawValue).joined(separator: ",")
    }
}

// MARK: - Rainbow HueSlider

struct HueSlider: View {
    @Binding var hue: Double

    var body: some View {
        GeometryReader { proxy in
            let width = max(proxy.size.width, 1)
            let thumbX = CGFloat(min(max(hue, 0), 360) / 360) * width

            ZStack(alignment: .leading) {
                HStack(spacing: 4) {
                    ForEach(0..<12, id: \.self) { index in
                        RoundedRectangle(cornerRadius: 6, style: .continuous)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color(hue: Double(index) / 12, saturation: 0.85, brightness: 1),
                                        Color(hue: Double(index + 1) / 12, saturation: 0.85, brightness: 1)
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                    }
                }
                .frame(height: 14)
                .frame(maxHeight: .infinity)

                Capsule()
                    .fill(Color.white)
                    .frame(width: 8, height: 30)
                    .shadow(color: .black.opacity(0.35), radius: 4, y: 1)
                    .offset(x: thumbX - 4)
            }
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        let fraction = min(max(value.location.x / width, 0), 1)
                        hue = Double(fraction) * 360
                    }
            )
        }
        .frame(height: 30)
    }
}

// MARK: - Detailed Settings Views

struct ThemeSettingsView: View {
    @AppStorage(Pref.themeMode) private var themeMode: ThemeMode = .dark
    @AppStorage(Pref.paletteStyle) private var paletteStyle: PaletteStyle = .neutral
    @AppStorage(Pref.accentHue) private var accentHue = 232.0
    @AppStorage(Pref.intensity) private var intensity = 0.73
    @AppStorage(Pref.applyIntensityToBackground) private var tintsBackground = true
    @AppStorage(Pref.surfaceBrightness) private var surfaceBrightness = 0.5
    @AppStorage(Pref.meshBrightness) private var meshBrightness = 1.0

    @Environment(\.appTheme) private var theme

    var body: some View {
        VStack(spacing: 16) {
            SettingsCard(title: "Theme Mode", symbol: "circle.lefthalf.filled") {
                Picker("Appearance", selection: $themeMode) {
                    ForEach(ThemeMode.allCases) { mode in Text(mode.title).tag(mode) }
                }
                .pickerStyle(.segmented)
            }

            SettingsCard(title: "Palette Style", symbol: "paintpalette") {
                Picker("Palette style", selection: $paletteStyle) {
                    ForEach(PaletteStyle.allCases) { style in Text(style.title).tag(style) }
                }
                .pickerStyle(.menu)

                HStack(spacing: 12) {
                    ForEach(paletteStyle.presetSwatches) { swatch in
                        Button {
                            withAnimation(.snappy(duration: 0.2)) {
                                accentHue = swatch.hue
                                intensity = swatch.intensity
                            }
                        } label: {
                            Circle()
                                .fill(Color(hue: swatch.hue / 360, saturation: swatch.intensity, brightness: swatch.brightness))
                                .frame(width: 22, height: 22)
                                .overlay(Circle().stroke(Color.white.opacity(0.9), lineWidth: abs(accentHue - swatch.hue) < 1.5 ? 2.5 : 0))
                                .scaleEffect(abs(accentHue - swatch.hue) < 1.5 ? 1.12 : 1)
                                .animation(.snappy(duration: 0.2), value: accentHue)
                        }
                        .buttonStyle(.plain)
                    }
                    Spacer()
                }
                .padding(.top, 4)
            }

            SettingsCard(title: "Accent Hue & Tuning", symbol: "slider.horizontal.3") {
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("Hue")
                        Spacer()
                        Text("\(Int(AppTheme.normalized(accentHue).rounded()))°")
                            .monospacedDigit()
                            .foregroundStyle(.secondary)
                    }
                    HueSlider(hue: $accentHue)

                    HStack {
                        Text("Intensity")
                        Spacer()
                        Text("\(Int((intensity * 100).rounded()))%")
                            .monospacedDigit()
                            .foregroundStyle(.secondary)
                    }
                    Slider(value: $intensity, in: 0...1)

                    Toggle("Apply intensity to background panels", isOn: $tintsBackground)
                        .toggleStyle(.switch)
                }
            }
        }
    }
}

struct HomeSettingsView: View {
    @AppStorage(Pref.homeShowRing) private var homeShowRing = true
    @AppStorage(Pref.homeShowQuote) private var homeShowQuote = true
    @AppStorage(Pref.homeShowClock) private var homeShowClock = true
    @AppStorage(Pref.homeGreetingText) private var homeGreetingText = "Ready to enter the flow."
    @AppStorage(Pref.homeRingScale) private var homeRingScale = 1.0

    var body: some View {
        VStack(spacing: 16) {
            SettingsCard(title: "Home Widgets", symbol: "house") {
                Text("Toggle UI elements visible on your Home dashboard.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Toggle("Show Daily Focus Ring", isOn: $homeShowRing)
                    .toggleStyle(.switch)
                    .animation(.snappy, value: homeShowRing)

                Toggle("Show Quote Widget", isOn: $homeShowQuote)
                    .toggleStyle(.switch)
                    .animation(.snappy, value: homeShowQuote)

                Toggle("Show Header Clock", isOn: $homeShowClock)
                    .toggleStyle(.switch)
                    .animation(.snappy, value: homeShowClock)
            }

            SettingsCard(title: "Home Content", symbol: "text.alignleft") {
                TextField("Main Greeting Text", text: $homeGreetingText)
                    .textFieldStyle(.roundedBorder)

                HStack {
                    Text("Ring Scale")
                    Spacer()
                    Text("\(Int(homeRingScale * 100))%").monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $homeRingScale, in: 0.5...1.5, step: 0.05)
            }
        }
    }
}

struct FocusSettingsView: View {
    @AppStorage(Pref.focusShowIntention) private var focusShowIntention = true
    @AppStorage(Pref.focusShowSmartBreaks) private var focusShowSmartBreaks = true
    @AppStorage(Pref.focusShowQuickAdjustments) private var focusShowQuickAdjustments = true
    @AppStorage(Pref.focusShowTaskPill) private var focusShowTaskPill = true
    @AppStorage(Pref.focusShowProgressBar) private var focusShowProgressBar = true
    @AppStorage(Pref.focusShowRoundDots) private var focusShowRoundDots = true
    @AppStorage(Pref.focusShowModePicker) private var focusShowModePicker = true
    @AppStorage(Pref.focusShowPresetMenu) private var focusShowPresetMenu = true
    @AppStorage(Pref.focusShowCaption) private var focusShowCaption = true
    @AppStorage(Pref.focusShowElapsed) private var focusShowElapsed = false
    @AppStorage(Pref.focusShowControls) private var focusShowControls = true
    @AppStorage(Pref.focusShowResetButton) private var focusShowResetButton = true
    @AppStorage(Pref.focusShowSkipButton) private var focusShowSkipButton = true

    @AppStorage(Pref.focusTintHue) private var focusTintHue = 10.0
    @AppStorage(Pref.focusTintBrightness) private var focusTintBrightness = 0.62
    @AppStorage(Pref.focusTintSaturation) private var focusTintSaturation = 0.75
    @AppStorage(Pref.shortBreakTintHue) private var shortBreakTintHue = 150.0
    @AppStorage(Pref.shortBreakTintBrightness) private var shortBreakTintBrightness = 0.60
    @AppStorage(Pref.shortBreakTintSaturation) private var shortBreakTintSaturation = 0.70
    @AppStorage(Pref.longBreakTintHue) private var longBreakTintHue = 215.0
    @AppStorage(Pref.longBreakTintBrightness) private var longBreakTintBrightness = 0.64
    @AppStorage(Pref.longBreakTintSaturation) private var longBreakTintSaturation = 0.75

    @AppStorage(Pref.focusDisplayStyle) private var displayStyle = "Glass"
    @AppStorage(Pref.focusAlignment) private var alignment = "Center"
    @AppStorage(Pref.clockFontSize) private var timerFontSize = 144.0
    @AppStorage(Pref.clockFontFamily) private var timerFontFamily = CustomFontOption.system.rawValue
    @AppStorage(Pref.clockFontWeight) private var timerFontWeight = ClockFontWeightOption.ultraLight.rawValue
    @AppStorage(Pref.dockTextSize) private var focusLabelSize = 11.0
    @AppStorage(Pref.focusWidgetScale) private var widgetScale = 1.0
    @AppStorage(Pref.focusWidgetOpacity) private var widgetOpacity = 1.0
    @AppStorage(Pref.timerCornerRadius) private var timerCornerRadius = 44.0
    @AppStorage(Pref.cardPaddingHorizontal) private var cardPaddingH = 56.0
    @AppStorage(Pref.cardPaddingVertical) private var cardPaddingV = 40.0
    @AppStorage(Pref.progressBarThickness) private var barThickness = 8.0

    var body: some View {
        VStack(spacing: 16) {
            SettingsCard(title: "Timer Color Lab", symbol: "paintpalette") {
                Text("Each brightness slider is an absolute ramp: 0% is pure black, 50% is the selected hue, and 100% is pure white. Fine 0.1% steps make precise matching possible.")
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                timerColorControls(
                    title: "Focus Mode",
                    hue: $focusTintHue,
                    saturation: $focusTintSaturation,
                    brightness: $focusTintBrightness,
                    color: TimerMode.focus.tint
                )
                Divider().opacity(0.35)
                timerColorControls(
                    title: "Short Break",
                    hue: $shortBreakTintHue,
                    saturation: $shortBreakTintSaturation,
                    brightness: $shortBreakTintBrightness,
                    color: TimerMode.shortBreak.tint
                )
                Divider().opacity(0.35)
                timerColorControls(
                    title: "Long Break",
                    hue: $longBreakTintHue,
                    saturation: $longBreakTintSaturation,
                    brightness: $longBreakTintBrightness,
                    color: TimerMode.longBreak.tint
                )
                HStack {
                    Button("Reset Timer Colors") {
                        focusTintHue = 10; focusTintSaturation = 0.75; focusTintBrightness = 0.62
                        shortBreakTintHue = 150; shortBreakTintSaturation = 0.70; shortBreakTintBrightness = 0.60
                        longBreakTintHue = 215; longBreakTintSaturation = 0.75; longBreakTintBrightness = 0.64
                    }
                    .buttonStyle(.bordered)
                    .focusable(false)
                    Spacer()
                }
            }

            SettingsCard(title: "Focus Display Studio", symbol: "rectangle.inset.filled") {
                Picker("Panel Style", selection: $displayStyle) {
                    Text("Glass").tag("Glass")
                    Text("Outline").tag("Outline")
                    Text("Minimal").tag("Minimal")
                }
                .pickerStyle(.segmented)

                Picker("Content Alignment", selection: $alignment) {
                    Text("Left").tag("Left")
                    Text("Center").tag("Center")
                    Text("Right").tag("Right")
                }
                .pickerStyle(.segmented)

                HStack { Text("Timer Panel Scale"); Spacer(); Text("\(Int(widgetScale * 100))%").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $widgetScale, in: 0.65...1.4, step: 0.01)
                HStack { Text("Timer Panel Opacity"); Spacer(); Text("\(Int(widgetOpacity * 100))%").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $widgetOpacity, in: 0.35...1, step: 0.01)
                HStack { Text("Panel Corner Radius"); Spacer(); Text("\(Int(timerCornerRadius)) pt").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $timerCornerRadius, in: 8...64, step: 1)
                HStack { Text("Horizontal Padding"); Spacer(); Text("\(Int(cardPaddingH)) pt").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $cardPaddingH, in: 12...96, step: 1)
                HStack { Text("Vertical Padding"); Spacer(); Text("\(Int(cardPaddingV)) pt").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $cardPaddingV, in: 8...72, step: 1)
                HStack { Text("Progress Thickness"); Spacer(); Text("\(Int(barThickness)) pt").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $barThickness, in: 2...18, step: 1)
            }

            SettingsCard(title: "Timer Typography", symbol: "textformat.size") {
                HStack { Text("Countdown Size"); Spacer(); Text("\(Int(timerFontSize)) pt").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $timerFontSize, in: 44...200, step: 1)
                Picker("Font Family", selection: $timerFontFamily) {
                    ForEach(CustomFontOption.allCases) { option in
                        Text(option.rawValue).tag(option.rawValue)
                    }
                }
                .pickerStyle(.menu)
                Picker("Font Weight", selection: $timerFontWeight) {
                    ForEach(ClockFontWeightOption.allCases) { option in
                        Text(option.rawValue).tag(option.rawValue)
                    }
                }
                .pickerStyle(.menu)
                HStack { Text("Focus Labels & Buttons"); Spacer(); Text("\(Int(focusLabelSize)) pt").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $focusLabelSize, in: 8...22, step: 1)
            }

            SettingsCard(title: "Visible Timer Elements", symbol: "rectangle.3.group") {
                Toggle("Show Preset Menu", isOn: $focusShowPresetMenu)
                Toggle("Show Mode Picker", isOn: $focusShowModePicker)
                Toggle("Show Phase Caption", isOn: $focusShowCaption)
                Toggle("Show Elapsed Time", isOn: $focusShowElapsed)
                Toggle("Show Session Intention Field", isOn: $focusShowIntention)
                Toggle("Show Focus Task Pill", isOn: $focusShowTaskPill)
                Toggle("Show Progress Bar", isOn: $focusShowProgressBar)
                Toggle("Show Round Dots", isOn: $focusShowRoundDots)
                Toggle("Show Start / Pause / Reset Controls", isOn: $focusShowControls)
                Toggle("Show Reset Button", isOn: $focusShowResetButton)
                Toggle("Show Skip Session Button", isOn: $focusShowSkipButton)
            }
            .toggleStyle(.switch)

            SettingsCard(title: "Focus Enhancements", symbol: "sparkles") {
                Toggle("Show Smart Break Suggestions", isOn: $focusShowSmartBreaks)
                Toggle("Show Quick Time Adjustments (−1m / +5m / +15m)", isOn: $focusShowQuickAdjustments)
                Label("The settings above are applied immediately to the Focus workspace.", systemImage: "checkmark.circle.fill")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .toggleStyle(.switch)
        }
    }

    @ViewBuilder
    private func timerColorControls(
        title: String,
        hue: Binding<Double>,
        saturation: Binding<Double>,
        brightness: Binding<Double>,
        color: Color
    ) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack(spacing: 10) {
                RoundedRectangle(cornerRadius: 7, style: .continuous)
                    .fill(color)
                    .frame(width: 30, height: 22)
                    .overlay(RoundedRectangle(cornerRadius: 7).strokeBorder(.white.opacity(0.25), lineWidth: 1))
                Text(title).font(.subheadline.weight(.semibold))
                Spacer()
                Text("H \(Int(hue.wrappedValue))° · S \(Int(saturation.wrappedValue * 100))% · B \(String(format: "%.1f", brightness.wrappedValue * 100))%")
                    .font(.system(size: 10, weight: .medium, design: .monospaced))
                    .foregroundStyle(.secondary)
            }
            HueSlider(hue: hue)
            HStack { Text("Saturation"); Spacer(); Text("\(Int(saturation.wrappedValue * 100))%").monospacedDigit().foregroundStyle(.secondary) }
            Slider(value: saturation, in: 0...1, step: 0.005)
            HStack { Text("Brightness · Black → White"); Spacer(); Text(String(format: "%.1f%%", brightness.wrappedValue * 100)).monospacedDigit().foregroundStyle(.secondary) }
            let hueMidpoint = TimerMode.absoluteBrightnessColor(hue: hue.wrappedValue, saturation: saturation.wrappedValue, brightness: 0.5)
            RoundedRectangle(cornerRadius: 4).fill(LinearGradient(colors: [.black, hueMidpoint, .white], startPoint: .leading, endPoint: .trailing)).frame(height: 8)
            Slider(value: brightness, in: 0...1, step: 0.001)
            HStack { Text("Absolute Black"); Spacer(); Text("Selected Hue"); Spacer(); Text("Absolute White") }
                .font(.system(size: 9, weight: .medium, design: .rounded))
                .foregroundStyle(.tertiary)
        }
    }
}

struct MiniWidgetSettingsView: View {
    @AppStorage(Pref.miniTimerShowMode) private var showMode = true
    @AppStorage(Pref.miniTimerShowProgress) private var showProgress = true
    @AppStorage(Pref.miniTimerShowControls) private var showControls = true
    @AppStorage(Pref.miniTimerShowTask) private var showTask = true
    @AppStorage(Pref.miniTimerAlwaysOnTop) private var alwaysOnTop = true
    @AppStorage(Pref.miniTimerScale) private var scale = 1.0
    @AppStorage(Pref.miniTimerOpacity) private var opacity = 1.0

    @Environment(\.openWindow) private var openWindow
    @Environment(\.dismissWindow) private var dismissWindow

    private func launchWidget() {
        openWindow(id: "miniTimer")
        NSApp.activate(ignoringOtherApps: true)
    }

    var body: some View {
        VStack(spacing: 16) {
            SettingsCard(title: "Widget Window Controls", symbol: "macwindow") {
                Text("Control the floating timer without needing to find it behind other windows.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack(spacing: 8) {
                    Button {
                        launchWidget()
                    } label: {
                        Label("Open / Show", systemImage: "pip")
                    }
                    .buttonStyle(.borderedProminent)
                    .keyboardShortcut("w", modifiers: [.command, .option])
                    .focusable(false)

                    Button {
                        MiniWidgetWindowController.minimize()
                    } label: {
                        Label("Minimize", systemImage: "minus")
                    }
                    .buttonStyle(.bordered)
                    .focusable(false)

                    Button(role: .destructive) {
                        dismissWindow(id: "miniTimer")
                    } label: {
                        Label("Close", systemImage: "xmark")
                    }
                    .buttonStyle(.bordered)
                    .focusable(false)
                }

                Button {
                    MiniWidgetWindowController.moveToDefaultPosition()
                    launchWidget()
                } label: {
                    Label("Restore Top-Right Position", systemImage: "arrow.up.right.square")
                }
                .buttonStyle(.plain)
                .foregroundStyle(.secondary)
                .focusable(false)
            }

            SettingsCard(title: "Widget Appearance", symbol: "slider.horizontal.3") {
                Toggle("Show Focus / Break Label", isOn: $showMode)
                    .toggleStyle(.switch)
                Toggle("Show Active Task", isOn: $showTask)
                    .toggleStyle(.switch)
                Toggle("Show Progress Bar", isOn: $showProgress)
                    .toggleStyle(.switch)
                Toggle("Show Playback Controls", isOn: $showControls)
                    .toggleStyle(.switch)
                Toggle("Keep Above Other Windows", isOn: $alwaysOnTop)
                    .toggleStyle(.switch)

                HStack {
                    Text("Widget Scale")
                    Spacer()
                    Text("\(Int(scale * 100))%")
                        .monospacedDigit()
                        .foregroundStyle(.secondary)
                }
                Slider(value: $scale, in: 0.8...1.5, step: 0.05)

                HStack {
                    Text("Widget Opacity")
                    Spacer()
                    Text("\(Int(opacity * 100))%")
                        .monospacedDigit()
                        .foregroundStyle(.secondary)
                }
                Slider(value: $opacity, in: 0.5...1.0, step: 0.05)
            }
        }
    }
}

struct TimerSettingsView: View {
    @AppStorage(Pref.focusMinutes) private var focusMinutes = 25
    @AppStorage(Pref.shortBreakMinutes) private var shortBreakMinutes = 5
    @AppStorage(Pref.longBreakMinutes) private var longBreakMinutes = 15
    @AppStorage(Pref.roundsBeforeLongBreak) private var roundsBeforeLong = 4
    @AppStorage(Pref.autoStartNext) private var autoStartNext = false
    @AppStorage(Pref.selectedPreset) private var selectedPresetID = "pomodoro"
    @AppStorage(Pref.focusScoreGoal) private var focusScoreGoal = 4.0

    @Environment(TimerModel.self) private var timer

    var body: some View {
        VStack(spacing: 16) {
            SettingsCard(title: "Presets", symbol: "timer") {
                Picker("Preset Selector", selection: $selectedPresetID) {
                    ForEach(TimerPreset.all) { preset in Text(preset.name).tag(preset.id) }
                }
                .pickerStyle(.menu)
                .onChange(of: selectedPresetID) { _, newID in
                    if let preset = TimerPreset.all.first(where: { $0.id == newID }) {
                        TimerPreset.apply(preset)
                        focusMinutes = preset.focus
                        shortBreakMinutes = preset.shortBreak
                        longBreakMinutes = preset.longBreak
                        roundsBeforeLong = preset.rounds
                        timer.applySettings()
                    }
                }
            }

            SettingsCard(title: "Session Lengths", symbol: "clock") {
                Stepper("Focus: \(focusMinutes) min", value: $focusMinutes, in: 1...180)
                Stepper("Short break: \(shortBreakMinutes) min", value: $shortBreakMinutes, in: 1...60)
                Stepper("Long break: \(longBreakMinutes) min", value: $longBreakMinutes, in: 1...90)
                Stepper("Rounds before long break: \(roundsBeforeLong)", value: $roundsBeforeLong, in: 2...8)
                Toggle("Automatically start next session", isOn: $autoStartNext)
            }

            SettingsCard(title: "Focus Score", symbol: "chart.bar.fill") {
                HStack {
                    Text("Daily Round Goal")
                    Spacer()
                    Text("\(Int(focusScoreGoal)) rounds").monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $focusScoreGoal, in: 1...12, step: 1)
                Text("Used to calculate your daily Focus Score in the Stats view.").font(.caption).foregroundStyle(.secondary)
            }
        }
    }
}

struct TypographySettingsView: View {
    @AppStorage(Pref.clockFontFamily) private var fontFamilyRaw = CustomFontOption.system.rawValue
    @AppStorage(Pref.customFontName) private var customFontName = ""
    @AppStorage(Pref.clockFontSize) private var clockFontSize = 144.0
    @AppStorage(Pref.clockFontWeight) private var clockFontWeightRaw = ClockFontWeightOption.ultraLight.rawValue
    @AppStorage(Pref.headerTextSize) private var headerTextSize = 14.0
    @AppStorage(Pref.dockTextSize) private var dockTextSize = 11.0
    @AppStorage(Pref.widgetTextSize) private var widgetTextSize = 14.0
    @AppStorage(Pref.widgetScale) private var widgetScale = 1.0

    var body: some View {
        VStack(spacing: 16) {
            SettingsCard(title: "Font Family", symbol: "textformat") {
                Picker("Font family", selection: $fontFamilyRaw) {
                    ForEach(CustomFontOption.allCases) { family in Text(family.rawValue).tag(family.rawValue) }
                }
                .pickerStyle(.menu)

                if fontFamilyRaw == CustomFontOption.custom.rawValue {
                    TextField("System Font Name (e.g. Avenir)", text: $customFontName)
                        .textFieldStyle(.roundedBorder)
                }
            }

            SettingsCard(title: "Digits Size & Weight", symbol: "timer") {
                HStack {
                    Text("Font Size")
                    Spacer()
                    Text("\(Int(clockFontSize)) pt").monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $clockFontSize, in: 40...180, step: 1)

                Picker("Font Weight", selection: $clockFontWeightRaw) {
                    ForEach(ClockFontWeightOption.allCases) { option in Text(option.rawValue).tag(option.rawValue) }
                }
                .pickerStyle(.menu)
            }

            SettingsCard(title: "Widget Typography", symbol: "rectangle.on.rectangle") {
                HStack { Text("Widget Text Size"); Spacer(); Text("\(Int(widgetTextSize)) pt").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $widgetTextSize, in: 9...30, step: 1)
                HStack { Text("Widget Scale"); Spacer(); Text("\(Int(widgetScale * 100))%").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $widgetScale, in: 0.7...1.5, step: 0.05)
                Text("Independent of the main focus timer digits.").font(.system(size: 12)).foregroundStyle(.secondary)
            }

            SettingsCard(title: "Interface Text Scale", symbol: "text.magnifyingglass") {
                HStack {
                    Text("Header Size")
                    Spacer()
                    Text("\(Int(headerTextSize)) pt").monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $headerTextSize, in: 8...24, step: 1)

                HStack {
                    Text("Dock & Button Label Size")
                    Spacer()
                    Text("\(Int(dockTextSize)) pt").monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $dockTextSize, in: 8...20, step: 1)
            }
        }
    }
}

struct PerModeBackgroundSettings: View {
    @Binding var activeMode: WorkspaceMode

    @State private var refreshID = UUID()

    var body: some View {
        VStack(spacing: 16) {
            Picker("Configure Background For", selection: $activeMode) {
                ForEach(WorkspaceMode.allCases) { mode in Text(mode.title).tag(mode) }
            }
            .pickerStyle(.segmented)

            SettingsCard(title: "\(activeMode.title) Mode Wallpaper", symbol: "photo") {
                HStack {
                    Text(currentFileName)
                    Spacer()
                    Button("Choose Image…") { chooseWallpaper() }.focusable(false)
                    Button("Remove") {
                        WallpaperManager.removeWallpaper(for: activeMode)
                        refreshID = UUID()
                    }
                    .focusable(false)
                    .disabled(currentFileName == "Default gradient")
                }
                if currentFileName == "Default gradient" {
                    Text("Supports static images, animated GIF/APNG, and video files (MP4, MOV).")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .id(refreshID)

            BackgroundEffectsSettings(mode: activeMode)
                .id(activeMode.rawValue)
        }
    }

    private var currentFileName: String {
        guard let url = WallpaperManager.getWallpaperURL(for: activeMode) else { return "Default gradient" }
        return url.lastPathComponent
    }

    private func chooseWallpaper() {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = [.image, .movie, .mpeg4Movie, .quickTimeMovie]
        guard panel.runModal() == .OK, let url = panel.url else { return }
        
        if WallpaperManager.saveWallpaper(from: url, for: activeMode) != nil {
            refreshID = UUID()
        }
    }
}

struct BackgroundEffectsSettings: View {
    let mode: WorkspaceMode

    @AppStorage private var blurStyle: String
    @AppStorage private var blurAmount: Double
    @AppStorage private var blurFocus: Double
    @AppStorage private var blurFocusX: Double
    @AppStorage private var blurFocusSize: Double
    @AppStorage private var brightness: Double
    @AppStorage private var saturation: Double
    @AppStorage private var contrast: Double
    @AppStorage private var vignette: Double
    @AppStorage private var backgroundOpacity: Double
    @AppStorage private var fogDensity: Double
    @AppStorage private var fogIsDark: Bool

    init(mode: WorkspaceMode) {
        self.mode = mode
        let key = mode.rawValue
        _blurStyle = AppStorage(wrappedValue: "None", Pref.backgroundBlurStyle(key))
        _blurAmount = AppStorage(wrappedValue: 12.0, Pref.backgroundBlurAmount(key))
        _blurFocus = AppStorage(wrappedValue: 0.48, Pref.backgroundBlurFocus(key))
        _blurFocusX = AppStorage(wrappedValue: 0.5, Pref.backgroundBlurFocusX(key))
        _blurFocusSize = AppStorage(wrappedValue: 0.42, Pref.backgroundBlurFocusSize(key))
        _brightness = AppStorage(wrappedValue: 1.0, Pref.backgroundBrightness(key))
        _saturation = AppStorage(wrappedValue: 1.0, Pref.backgroundSaturation(key))
        _contrast = AppStorage(wrappedValue: 1.0, Pref.backgroundContrast(key))
        _vignette = AppStorage(wrappedValue: 0.0, Pref.backgroundVignette(key))
        _backgroundOpacity = AppStorage(wrappedValue: 1.0, Pref.backgroundOpacity(key))
        _fogDensity = AppStorage(wrappedValue: 0.25, Pref.workspaceFogDensity(key))
        _fogIsDark = AppStorage(wrappedValue: true, Pref.workspaceFogIsDark(key))
    }

    var body: some View {
        VStack(spacing: 16) {
            SettingsCard(title: "Blur & Depth", symbol: "aqi.medium") {
                Text("Choose how the wallpaper is softened. Gaussian applies an even blur; Radial keeps a movable focus area; Tilt Shift softens the top and bottom; Glass layers a translucent material.")
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                Picker("Blur Type", selection: $blurStyle) {
                    Text("Off").tag("None")
                    Text("Gaussian").tag("Gaussian")
                    Text("Radial").tag("Radial")
                    Text("Tilt Shift").tag("Tilt Shift")
                    Text("Glass").tag("Glass")
                    Text("Soft Focus").tag("Soft Focus")
                }
                .pickerStyle(.menu)

                HStack(spacing: 7) {
                    Button("Clear") { blurStyle = "None"; blurAmount = 12; vignette = 0 }
                    Button("Dreamy") { blurStyle = "Gaussian"; blurAmount = 18; saturation = 0.88; contrast = 0.92; vignette = 0.18 }
                    Button("Focus") { blurStyle = "Radial"; blurAmount = 20; blurFocus = 0.48; blurFocusX = 0.5; blurFocusSize = 0.42; saturation = 1.0; contrast = 1.05; vignette = 0.12 }
                    Button("Cinematic") { blurStyle = "Tilt Shift"; blurAmount = 16; saturation = 1.08; contrast = 1.18; vignette = 0.32 }
                }
                .buttonStyle(.bordered)
                .controlSize(.small)
                .focusable(false)

                HStack {
                    Text("Blur Strength")
                    Spacer()
                    Text("\(Int(blurAmount)) px").monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $blurAmount, in: 0...48, step: 0.5)
                if blurStyle == "Radial" {
                    HStack {
                        Text("Focus Position")
                        Spacer()
                        Text("\(Int(blurFocus * 100))%").monospacedDigit().foregroundStyle(.secondary)
                    }
                    Slider(value: $blurFocus, in: 0...1, step: 0.01)
                    HStack {
                        Text("Horizontal Focus")
                        Spacer()
                        Text("\(Int(blurFocusX * 100))%").monospacedDigit().foregroundStyle(.secondary)
                    }
                    Slider(value: $blurFocusX, in: 0...1, step: 0.01)
                    HStack {
                        Text("Focus Area Size")
                        Spacer()
                        Text("\(Int(blurFocusSize * 100))%").monospacedDigit().foregroundStyle(.secondary)
                    }
                    Slider(value: $blurFocusSize, in: 0.1...0.95, step: 0.01)
                }
                HStack {
                    Label("Sharp", systemImage: "viewfinder")
                    Spacer()
                    Label("Dreamy", systemImage: "sparkles")
                }
                .font(.caption)
                .foregroundStyle(.tertiary)
                Text("Radial and Tilt Shift use layered wallpaper rendering. Video or animated wallpapers may use more GPU while those effects are enabled.")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            SettingsCard(title: "Image Tuning", symbol: "slider.horizontal.3") {
                HStack { Text("Brightness"); Spacer(); Text("\(Int(brightness * 100))%").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $brightness, in: 0...2, step: 0.005)
                HStack {
                    Text("Absolute Black").font(.caption2).foregroundStyle(.secondary)
                    Spacer()
                    Text("Original").font(.caption2).foregroundStyle(.secondary)
                    Spacer()
                    Text("Bright White").font(.caption2).foregroundStyle(.secondary)
                }
                HStack { Text("Saturation"); Spacer(); Text("\(Int(saturation * 100))%").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $saturation, in: 0...2, step: 0.01)
                HStack { Text("Contrast"); Spacer(); Text("\(Int(contrast * 100))%").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $contrast, in: 0.5...1.8, step: 0.01)
                HStack { Text("Edge Vignette"); Spacer(); Text("\(Int(vignette * 100))%").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $vignette, in: 0...0.85, step: 0.01)
                HStack { Text("Wallpaper Opacity"); Spacer(); Text("\(Int(backgroundOpacity * 100))%").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $backgroundOpacity, in: 0...1, step: 0.01)
            }

            SettingsCard(title: "Fog & Backdrop Density", symbol: "drop.halffull") {
                HStack { Text("Fog Density"); Spacer(); Text("\(Int(fogDensity * 100))%").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $fogDensity, in: 0...0.9, step: 0.005)
                Picker("Fog Tint", selection: $fogIsDark) {
                    Text("Black Fog").tag(true)
                    Text("White Fog").tag(false)
                }
                .pickerStyle(.segmented)
            }

            SettingsCard(title: "Reset Background", symbol: "arrow.counterclockwise") {
                Button("Reset \(mode.title) Background Effects") {
                    blurStyle = "None"
                    blurAmount = 12
                    blurFocus = 0.48
                    blurFocusX = 0.5
                    blurFocusSize = 0.42
                    brightness = 1
                    saturation = 1
                    contrast = 1
                    vignette = 0
                    backgroundOpacity = 1
                    fogDensity = 0.25
                    fogIsDark = true
                }
                .buttonStyle(.bordered)
                .focusable(false)
            }
        }
        .onChange(of: fogDensity) { _, value in UserDefaults.standard.set(value, forKey: Pref.fogDensity) }
        .onChange(of: fogIsDark) { _, value in UserDefaults.standard.set(value, forKey: Pref.fogIsDark) }
        .onAppear {
            let defaults = UserDefaults.standard
            if defaults.object(forKey: Pref.workspaceFogDensity(mode.rawValue)) == nil {
                fogDensity = defaults.object(forKey: Pref.fogDensity) as? Double ?? 0.25
            }
            if defaults.object(forKey: Pref.workspaceFogIsDark(mode.rawValue)) == nil {
                fogIsDark = defaults.object(forKey: Pref.fogIsDark) as? Bool ?? true
            }
        }
    }
}

struct AmbientStudioSettingsView: View {
    @AppStorage(Pref.ambientShowDate) private var showDate = true
    @AppStorage(Pref.ambientShowSeconds) private var showSeconds = false
    @AppStorage(Pref.ambientShowGreeting) private var showGreeting = true
    @AppStorage(Pref.ambientShowQuote) private var showQuote = false
    @AppStorage(Pref.ambientShowFocusLabel) private var showFocusLabel = true
    @AppStorage(Pref.ambientClockStyle) private var clockStyle = "Glass"
    @AppStorage(Pref.ambientClockAlignment) private var alignment = "Center"
    @AppStorage(Pref.ambientClockSize) private var clockSize = 112.0
    @AppStorage(Pref.ambientWidgetScale) private var widgetScale = 1.0
    @AppStorage(Pref.ambientWidgetOpacity) private var widgetOpacity = 0.82
    @AppStorage(Pref.ambientDateStyle) private var dateStyle = "Full"
    @AppStorage(Pref.clockUses24Hour) private var uses24Hour = true

    var body: some View {
        VStack(spacing: 16) {
            SettingsCard(title: "Ambient Display", symbol: "moon.stars") {
                Text("Build a calm desk display with only the information you want visible. Changes appear immediately in Ambient mode.").font(.system(size: 12)).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
                Picker("Widget Style", selection: $clockStyle) { Text("Glass Panel").tag("Glass"); Text("Minimal").tag("Minimal") }.pickerStyle(.segmented)
                Picker("Alignment", selection: $alignment) { Text("Left").tag("Left"); Text("Center").tag("Center"); Text("Right").tag("Right") }.pickerStyle(.segmented)
                Picker("Date Format", selection: $dateStyle) { Text("Full").tag("Full"); Text("Compact").tag("Compact"); Text("Numeric").tag("Numeric") }.pickerStyle(.menu)
                Toggle("Show date", isOn: $showDate)
                Toggle("Show seconds", isOn: $showSeconds)
                Toggle("Show greeting", isOn: $showGreeting)
                Toggle("Show focus mantra", isOn: $showFocusLabel)
                Toggle("Show ambient quote", isOn: $showQuote)
                Toggle("Use 24-hour time", isOn: $uses24Hour)
            }
            SettingsCard(title: "Ambient Widget Geometry", symbol: "arrow.up.left.and.arrow.down.right") {
                HStack { Text("Clock Size"); Spacer(); Text("\(Int(clockSize)) pt").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $clockSize, in: 44...190, step: 1)
                HStack { Text("Overall Widget Scale"); Spacer(); Text("\(Int(widgetScale * 100))%").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $widgetScale, in: 0.55...1.5, step: 0.05)
                HStack { Text("Widget Opacity"); Spacer(); Text("\(Int(widgetOpacity * 100))%").monospacedDigit().foregroundStyle(.secondary) }
                Slider(value: $widgetOpacity, in: 0.35...1, step: 0.01)
            }
            SettingsCard(title: "Quick Layout Tips", symbol: "sparkles") {
                Label("Minimal removes the glass card for a wallpaper-first look.", systemImage: "rectangle")
                Label("Left and Right alignment leave room for desktop content.", systemImage: "align.horizontal.left")
                Label("Hide the greeting and mantra for a pure clock display.", systemImage: "clock")
            }.font(.system(size: 12))
        }
    }
}

struct AudioSettingsView: View {
    @AppStorage(Pref.selectedSound) private var selectedSound = "Glass"
    @AppStorage(Pref.alertVolume) private var alertVolume = 1.0

    private let soundNames = ["Glass", "Hero", "Purr", "Funk", "Submarine", "Basso", "Ping", "Pop", "Sosumi", "Tink", "System Beep"]

    var body: some View {
        VStack(spacing: 16) {
            SettingsCard(title: "Audio Alerts Hub", symbol: "speaker.wave.2") {
                Picker("Sound Notification", selection: $selectedSound) {
                    ForEach(soundNames, id: \.self) { sound in Text(sound).tag(sound) }
                }
                .pickerStyle(.menu)

                HStack {
                    Text("Master Volume")
                    Spacer()
                    Text("\(Int(alertVolume * 100))%").monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $alertVolume, in: 0...1.0)

                Button("Play Test Sound") { AudioHelper.playSound(named: selectedSound) }
                    .buttonStyle(.bordered)
                    .focusable(false)
            }
        }
    }
}

struct GlassSettingsView: View {
    @AppStorage(Pref.glassStyle) private var glassStyleRaw = GlassStyle.glassmorphism.rawValue
    @AppStorage(Pref.timerCornerRadius) private var timerCornerRadius = 44.0
    @AppStorage(Pref.cardPaddingHorizontal) private var cardPaddingH = 56.0
    @AppStorage(Pref.cardPaddingVertical) private var cardPaddingV = 40.0
    @AppStorage(Pref.progressBarThickness) private var barThickness = 8.0
    @AppStorage(Pref.meshAnimationSpeed) private var animSpeed = 1.0
    @AppStorage(Pref.meshIntensity) private var meshIntensity = 1.0
    @AppStorage(Pref.borderWidth) private var borderWidth = 1.0
    @AppStorage(Pref.borderOpacity) private var borderOpacity = 0.45

    var body: some View {
        VStack(spacing: 16) {
            SettingsCard(title: "Material Style", symbol: "sparkles.rectangle.stack") {
                Picker("Glass Type", selection: $glassStyleRaw) {
                    ForEach(GlassStyle.allCases) { style in
                        Text(style.rawValue).tag(style.rawValue)
                    }
                }
                .pickerStyle(.segmented)
            }

            SettingsCard(title: "Glass Geometry", symbol: "square.on.square") {
                HStack {
                    Text("Timer Corner Radius")
                    Spacer()
                    Text("\(Int(timerCornerRadius)) pt").monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $timerCornerRadius, in: 12...48, step: 1)

                HStack {
                    Text("Horizontal Card Padding")
                    Spacer()
                    Text("\(Int(cardPaddingH)) pt").monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $cardPaddingH, in: 24...80, step: 2)

                HStack {
                    Text("Vertical Card Padding")
                    Spacer()
                    Text("\(Int(cardPaddingV)) pt").monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $cardPaddingV, in: 20...60, step: 2)

                HStack {
                    Text("Progress Bar Thickness")
                    Spacer()
                    Text("\(Int(barThickness)) pt").monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $barThickness, in: 4...16, step: 1)
            }

            SettingsCard(title: "Border Stroke Styling", symbol: "square.dashed") {
                HStack {
                    Text("Stroke Width")
                    Spacer()
                    Text(String(format: "%.1f pt", borderWidth)).monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $borderWidth, in: 0.5...4.0, step: 0.5)

                HStack {
                    Text("Stroke Opacity")
                    Spacer()
                    Text("\(Int(borderOpacity * 100))%").monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $borderOpacity, in: 0...1.0)
            }
        }
    }
}

struct LayoutSnapSettingsView: View {
    @AppStorage(Pref.gridSize) private var gridSize = 40.0

    var body: some View {
        VStack(spacing: 16) {
            SettingsCard(title: "Widget Snap Grid", symbol: "uiwindow.split.2x1") {
                HStack {
                    Text("Snap Grid Cell Size")
                    Spacer()
                    Text("\(Int(gridSize)) pt").monospacedDigit().foregroundStyle(.secondary)
                }
                Slider(value: $gridSize, in: 10...80, step: 5)
            }
        }
    }
}

struct QuoteSettingsView: View {
    @AppStorage(Pref.quoteInterval) private var quoteIntervalSeconds = 15.0
    @AppStorage(Pref.quoteIntervalUnit) private var intervalUnit = "Seconds"

    private var multiplier: Double {
        switch intervalUnit {
        case "Minutes": return 60
        case "Hours": return 3600
        default: return 1
        }
    }

    private var intervalValue: Double { quoteIntervalSeconds / multiplier }

    private var intervalRange: ClosedRange<Double> {
        switch intervalUnit {
        case "Minutes": return 1...60
        case "Hours": return 1...24
        default: return 3...60
        }
    }

    var body: some View {
        SettingsCard(title: "Quote Rotation", symbol: "quote.bubble") {
            Text("Choose how often Stwdy refreshes the featured thought.")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Picker("Interval unit", selection: $intervalUnit) {
                Text("Seconds").tag("Seconds")
                Text("Minutes").tag("Minutes")
                Text("Hours").tag("Hours")
            }
            .pickerStyle(.segmented)
            .onChange(of: intervalUnit) { _, newUnit in
                let lower: Double
                let upper: Double
                switch newUnit {
                case "Minutes":
                    lower = 60
                    upper = 60 * 60
                case "Hours":
                    lower = 60 * 60
                    upper = 24 * 60 * 60
                default:
                    lower = 3
                    upper = 60
                }
                quoteIntervalSeconds = min(max(quoteIntervalSeconds, lower), upper)
            }

            HStack {
                Text("Rotate every")
                Spacer()
                Text("\(Int(intervalValue.rounded())) \(intervalUnit.lowercased())")
                    .monospacedDigit()
                    .foregroundStyle(.secondary)
            }

            Slider(
                value: Binding(
                    get: { intervalValue },
                    set: { quoteIntervalSeconds = $0 * multiplier }
                ),
                in: intervalRange,
                step: 1
            )
            .animation(.snappy(duration: 0.2), value: intervalUnit)

            HStack {
                Label("Fast inspiration", systemImage: "sparkles")
                Spacer()
                Text("Long-form reading")
            }
            .font(.caption)
            .foregroundStyle(.tertiary)
        }
    }
}

struct ClockSettingsView: View {
    @AppStorage(Pref.clockUses24Hour) private var uses24Hour = true

    var body: some View {
        SettingsCard(title: "Clock Format", symbol: "clock") {
            Text("Choose how the live clock in the top-right corner displays time.")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Picker("Time format", selection: $uses24Hour) {
                Text("24-hour").tag(true)
                Text("12-hour").tag(false)
            }
            .pickerStyle(.segmented)

            HStack {
                Label("Preview", systemImage: "clock")
                Spacer()
                Text(Date.now.formatted(
                    Date.FormatStyle(date: .omitted, time: .shortened)
                        .locale(Locale(identifier: uses24Hour ? "en_GB" : "en_US"))
                ))
                .font(.system(size: 22, weight: .medium, design: .rounded))
                .monospacedDigit()
                .contentTransition(.numericText())
            }
            .padding(14)
            .background(.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
    }
}

struct InterfacePreviewSettingsView: View {
    @AppStorage(Pref.settingsLivePreview) private var livePreview = true
    @AppStorage(Pref.settingsPanelOpacity) private var panelOpacity = 0.66
    @AppStorage(Pref.settingsLastSection) private var lastSectionRaw = SettingsSection.themes.rawValue

    var body: some View {
        VStack(spacing: 16) {
            SettingsCard(title: "Live Workspace Preview", symbol: "eye") {
                Text("Keep the workspace visible behind Settings while changing colors, glass, wallpaper, and layout. The controls and text stay fully opaque; only the glass surface becomes more transparent.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Toggle("Show the live workspace through Settings", isOn: $livePreview)
                    .toggleStyle(.switch)

                HStack {
                    Text("Settings Glass Opacity")
                    Spacer()
                    Text("\(Int(panelOpacity * 100))%")
                        .monospacedDigit()
                        .foregroundStyle(.secondary)
                }
                Slider(value: $panelOpacity, in: 0.25...1.0, step: 0.01)
                    .disabled(!livePreview)

                HStack(spacing: 8) {
                    Image(systemName: "eye.fill")
                        .foregroundStyle(.secondary)
                    Text(livePreview ? "Live preview is enabled" : "Solid settings surface is enabled")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                }
            }

            SettingsCard(title: "Remembered Navigation", symbol: "arrow.uturn.backward") {
                Label("Last visited settings page is remembered automatically", systemImage: "checkmark.circle.fill")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.primary)
                Text("Close Settings and open it again — Stwdy will return to the section you were using, even after restarting the app.")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                HStack {
                    Text("Last visited page")
                    Spacer()
                    Text(SettingsSection(rawValue: lastSectionRaw)?.title ?? "Themes & Colors")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 4)
            }
        }
    }
}

struct ShortcutRow: View {
    let title: String
    let keys: [String]
    var detail: String? = nil

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                if let detail {
                    Text(detail)
                        .font(.system(size: 10))
                        .foregroundStyle(.secondary)
                }
            }
            Spacer(minLength: 8)
            HStack(spacing: 4) {
                ForEach(keys, id: \.self) { key in
                    Text(key)
                        .font(.system(size: 10, weight: .semibold, design: .rounded))
                        .monospaced()
                        .padding(.horizontal, 7)
                        .padding(.vertical, 5)
                        .background(.white.opacity(0.09), in: RoundedRectangle(cornerRadius: 6, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 6, style: .continuous).stroke(.white.opacity(0.10), lineWidth: 1))
                }
            }
        }
        .padding(.vertical, 4)
    }
}

struct ShortcutsInfoSettingsView: View {
    var body: some View {
        VStack(spacing: 16) {
            SettingsCard(title: "Workspace & Panels", symbol: "square.grid.2x2") {
                ShortcutRow(title: "Open Tasks", keys: ["⌘", "1"])
                ShortcutRow(title: "Open Notes", keys: ["⌘", "2"])
                ShortcutRow(title: "Open Stats", keys: ["⌘", "3"])
                ShortcutRow(title: "Open Settings", keys: ["⌘", "4"])
                Divider().opacity(0.35)
                ShortcutRow(title: "Switch to Home", keys: ["⌘", "⌥", "1"])
                ShortcutRow(title: "Switch to Focus", keys: ["⌘", "⌥", "2"])
                ShortcutRow(title: "Switch to Ambient", keys: ["⌘", "⌥", "3"])
            }

            SettingsCard(title: "Timer & Interface", symbol: "timer") {
                ShortcutRow(title: "Start / Pause Timer", keys: ["Space"])
                ShortcutRow(title: "Reset Timer", keys: ["⌘", "R"])
                ShortcutRow(title: "Skip to Next Phase", keys: ["⌘", "K"])
                ShortcutRow(title: "Toggle Zen Mode", keys: ["Z"])
                ShortcutRow(title: "Toggle Layout Editing", keys: ["⌘", "⌥", "L"])
                ShortcutRow(title: "Close the open in-app panel", keys: ["Esc"])
            }

            SettingsCard(title: "Mini Timer Widget", symbol: "pip") {
                ShortcutRow(title: "Open / Bring Widget Forward", keys: ["⌘", "⌥", "W"])
                ShortcutRow(title: "Minimize Widget to Dock", keys: ["⌘", "M"], detail: "When the Mini Timer window is active")
                ShortcutRow(title: "Close Mini Timer Widget", keys: ["⌘", "⇧", "W"], detail: "When the Mini Timer window is active")
                Divider().opacity(0.35)
                Text("The on-screen Widget button and the Mini Widget settings page also provide mouse controls for opening, minimizing, and closing the floating timer.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            SettingsCard(title: "Quick Tips", symbol: "lightbulb") {
                Label("Shortcuts are shown with macOS symbols: ⌘ Command, ⌥ Option, ⇧ Shift", systemImage: "keyboard")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text("Some shortcuts are window-scoped. For example, minimize and close commands apply while the Mini Timer window is active. If a shortcut conflicts with an active text field, the text field may receive the keystroke instead.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

struct DataResetSettingsView: View {
    @State private var confirmReset = false

    var body: some View {
        VStack(spacing: 16) {
            SettingsCard(title: "Reset Data", symbol: "trash") {
                Text("This will permanently delete all focus history, tasks, and notes.")
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)

                Button("Reset All Data", role: .destructive) {
                    confirmReset = true
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
            }
        }
        .confirmationDialog("Reset all app data?", isPresented: $confirmReset, titleVisibility: .visible) {
            Button("Reset Everything", role: .destructive) {
                UserDefaults.standard.removePersistentDomain(forName: Bundle.main.bundleIdentifier!)
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("This action cannot be undone. Stwdy will return to its default state.")
        }
    }
}

struct SettingsCard<Content: View>: View {
    let title: String
    let symbol: String
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label(title, systemImage: symbol)
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundStyle(.secondary)
            content()
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassCard(cornerRadius: 18)
    }
}
