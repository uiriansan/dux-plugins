import QtQuick
import QtQuick.Layouts
import qs.Common
import qs.Modules.Plugins
import qs.DCommon.Widgets
import qs.Modules.Settings.Widgets

Column {
    id: root
    spacing: Theme.spacingL

    StyledText {
        width: parent.width
        text: "My Presets"
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Bold
        color: Theme.surfaceText
    }

    DButton {
        iconName: "new_window"
        text: "New Preset"
        enabled: true
        onClicked: root.modalOpened = !root.modalOpened
    }

    Rectangle {
        width: parent.width
        height: Theme.dividerWidth
        color: Theme.outlineVariant
    }
}
