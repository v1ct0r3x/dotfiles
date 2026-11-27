import QtQuick

pragma Singleton

QtObject {
    // Catppuccin Mocha Palette
    readonly property color rosewater: "#f5e0dc"
    readonly property color flamingo: "#f2cdcd"
    readonly property color pink: "#f5c2e7"
    readonly property color mauve: "#cba6f7"
    readonly property color red: "#f38ba8"
    readonly property color maroon: "#eba0ac"
    readonly property color peach: "#fab387"
    readonly property color yellow: "#f9e2af"
    readonly property color green: "#a6e3a1"
    readonly property color teal: "#94e2d5"
    readonly property color sky: "#89dceb"
    readonly property color sapphire: "#74c7ec"
    readonly property color blue: "#89b4fa"
    readonly property color lavender: "#b4befe" // User's accent

    readonly property color text: "#cdd6f4"
    readonly property color subtext1: "#bac2de"
    readonly property color subtext0: "#a6adc8"
    readonly property color overlay2: "#9399b2"
    readonly property color overlay1: "#7f849c"
    readonly property color overlay0: "#6c7086"
    readonly property color surface2: "#585b70"
    readonly property color surface1: "#45475a"
    readonly property color surface0: "#313244"
    readonly property color base: "#1e1e2e"
    readonly property color mantle: "#181825"
    readonly property color crust: "#11111b"

    // Translucent bar styling (bar only, popup stays solid)
    readonly property color barBg: Qt.rgba(17/255, 17/255, 27/255, 0.45)
    readonly property color barBgHover: Qt.rgba(24/255, 24/255, 37/255, 0.65)
    readonly property color popupBg: Qt.rgba(30/255, 30/255, 46/255, 0.98)

    // Functional aliases
    readonly property color accent: lavender
    readonly property color bgPrimary: mantle
    readonly property color bgCard: surface0
    readonly property color bgCardHover: surface1
    readonly property color borderMuted: Qt.rgba(180/255, 190/255, 254/255, 0.15)
    readonly property color barBorder: Qt.rgba(180/255, 190/255, 254/255, 0.65)
    readonly property color borderHighlight: lavender

    // Typography
    readonly property string fontFamily: "JetBrainsMono Nerd Font Propo"
    readonly property string fontMono: "JetBrainsMono Nerd Font"

    // Animation
    readonly property int animFast: 150
    readonly property int animNormal: 250
}
