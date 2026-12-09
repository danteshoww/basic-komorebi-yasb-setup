import QtQuick
import Yasb.Themes

Theme {
    colors {
        text: "{{ colors.on_background.default.hex }}"
        textSecondary: Qt.alpha("{{ colors.on_background.default.hex }}", 0.773)
        textTertiary: Qt.alpha("{{ colors.on_background.default.hex }}", 0.53)
        textDisabled: Qt.alpha("{{ colors.on_background.default.hex }}", 0.365)
        textOnAccent: "{{ colors.background.default.hex }}"
        background: "{{ colors.background.default.hex }}"
        backgroundSecondary: "{{ colors.surface_container_low.default.hex }}"
        card: "{{ colors.surface_container_low.default.hex }}"
        cardBorder: "{{ colors.surface_container.default.hex }}"
        border: "{{ colors.surface_container.default.hex }}"
        divider: "{{ colors.surface_container.default.hex }}"
        hover: "{{ colors.surface_container_high.default.hex }}"
        pressed: Qt.alpha("{{ colors.on_background.default.hex }}", 0.04)
        selected: Qt.alpha("{{ colors.on_background.default.hex }}", 0.06)
        control: Qt.alpha("{{ colors.on_background.default.hex }}", 0.06)
        controlHover: Qt.alpha("{{ colors.on_background.default.hex }}", 0.08)
        controlPressed: Qt.alpha("{{ colors.on_background.default.hex }}", 0.03)
        controlBorder: Qt.alpha("{{ colors.on_background.default.hex }}", 0.07)
        accent: "{{ colors.primary_container.default.hex }}"
        success: "{{ colors.error_container.default.hex | set_hue: 120 | set_saturation: 65 | set_lightness: 68 }}"
        warning: "{{ colors.error_container.default.hex | set_hue: 45  | set_saturation: 75 | set_lightness: 70 }}"
        critical: "{{ colors.error_container.default.hex }}"
    }

    bar {
        background: colors.background
        border: colors.border
        font.family: "Rubik"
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
        font.family: "Rubik"
        iconFont.family: "Material Symbols Rounded"
    }

    menu {
        background: colors.background
        border: colors.border
        radius: 8
        font.family: "Rubik"
        font.pixelSize: 12
        openDuration: 150
    }
}