import QtQuick
import QtQuick.Layouts
import qs.Common
import qs.Modules.Plugins
import qs.DCommon.Widgets
import qs.Modules.Settings.Widgets

Column {
    id: root
    spacing: Theme.spacingL

    property bool useBuiltInIcons: popoutUseBuiltInIcons.value

    StyledText {
        width: parent.width
        text: "Popout"
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Bold
        color: Theme.surfaceText
    }

    ToggleSetting {
        settingKey: "popoutCloseOnLayoutSelect"
        label: "Close on layout selected"
        defaultValue: false
    }

    ToggleSetting {
        id: popoutUseBuiltInIcons
        settingKey: "popoutUseBuiltInIcons"
        label: "Use built-in layout icons"
        description: "You can customize the icons in the 'Layouts' tab if disable."
        defaultValue: true
    }

    Rectangle {
        width: parent.width
        height: Theme.dividerWidth
        color: Theme.outlineVariant
    }

    Column {
        width: parent.width
        spacing: 10

        Column {
            width: parent.width
            spacing: Theme.spacingXS

            StyledText {
                width: parent.width
                text: "Sections"
                font.pixelSize: Theme.fontSizeLarge
                font.weight: Font.Bold
                color: Theme.surfaceText
            }

            StyledText {
                width: parent.width
                text: "Select which sections to display in the popout."

                font.pixelSize: Theme.fontSizeSmall
                color: Theme.surfaceVariantText
                wrapMode: Text.WordWrap
            }
        }

        ToggleSetting {
            settingKey: "popoutSectionsLayouts"
            label: "Layouts"
            defaultValue: true
            enabled: false
        }

        ToggleSetting {
            settingKey: "popoutSectionsPresets"
            label: "Presets"
            defaultValue: true
        }
    }
}
