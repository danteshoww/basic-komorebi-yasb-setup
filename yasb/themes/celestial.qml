import QtQuick
import Yasb.Themes

// Celestial: tema escuro com a paleta da ilustração (céu noturno azul-índigo, vestido lilás e pétalas ciano).
// Mesma estrutura do matugen.qml, mas com cores fixas: não é sobrescrito pelo matugen.
Theme {
    id: celestial

    component Palette: QtObject {
        // Extraídas da imagem
        readonly property color night: "#000000"
        readonly property color navy: "#0F1433"
        readonly property color indigo: "#212A51"
        readonly property color royal: "#283D78"
        readonly property color steel: "#3A629F"
        readonly property color sky: "#4D89C1"
        readonly property color cyan: "#67BDEC"
        readonly property color ice: "#91D3F3"
        readonly property color periwinkle: "#889ED2"
        readonly property color mist: "#B4BDDF"
        readonly property color moon: "#DFE5F3"
        readonly property color lilac: "#A592A9"
        readonly property color petal: "#5ED0D9"
        // Derivadas (estados): tons do próprio céu/cabelo, ajustados para ler como verde, ouro e rosa
        readonly property color gold: "#E8CF94"
        readonly property color rose: "#F28FA8"
        readonly property color mint: "#7FE0C4"
    }

    readonly property Palette p: Palette {}

    colors {
        text: p.moon
        textSecondary: Qt.alpha(p.moon, 0.773)
        textTertiary: Qt.alpha(p.moon, 0.53)
        textDisabled: Qt.alpha(p.moon, 0.365)
        textOnAccent: p.night
        background: "#000000"
        backgroundSecondary: "#000000"
        card: "#0A0A0C"
        cardBorder: "#1C1C24"
        border: "#1C1C24"
        divider: "#1C1C24"
        hover: Qt.alpha(p.periwinkle, 0.16)
        pressed: Qt.alpha(p.periwinkle, 0.08)
        selected: Qt.alpha(p.cyan, 0.16)
        control: Qt.alpha(p.mist, 0.07)
        controlHover: Qt.alpha(p.mist, 0.12)
        controlPressed: Qt.alpha(p.mist, 0.04)
        controlBorder: Qt.alpha(p.periwinkle, 0.2)
        smoke: Qt.alpha("#000000", 0.6)
        accent: p.cyan
        success: p.mint
        warning: p.gold
        critical: p.rose
    }

    bar {
        background: colors.background
        border: colors.border
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 13
        iconFont.family: "Material Symbols Rounded"
        iconFont.pixelSize: 16
        iconFont.weight: 400
    }

    popup {
        background: colors.background
        border: colors.border
        radius: 8
        gap: 8
        openDuration: 180
        closeDuration: 140
        font.family: "JetBrainsMono Nerd Font"
        iconFont.family: "Material Symbols Rounded"
        iconFont.weight: 400
    }

    menu {
        background: "#000000"
        border: colors.border
        radius: 8
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 12
        openDuration: 150
    }
}
