import QtQuick
import QtQuick.Layouts
import qs.Common
import qs.Modules.Plugins
import qs.DCommon.Widgets
import qs.Modules.Settings.Widgets
import "Layouts.js" as Layouts

Column {
    id: root
    spacing: Theme.spacingL

    Column {
        id: layoutsOptions
        width: parent.width
        spacing: 20

        Column {
            width: parent.width
            spacing: Theme.spacingXS

            StyledText {
                width: parent.width
                text: "Layouts"
                font.pixelSize: Theme.fontSizeLarge
                font.weight: Font.Bold
                color: Theme.surfaceText
            }

            StyledText {
                width: parent.width
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.surfaceVariantText
                wrapMode: Text.WordWrap
                textFormat: Text.RichText
                text: 'Assign custom labels and icons to each layout. You can find all available icons on <a style="color: white; text-decoration: underline;" href="https://fonts.google.com/icons?">Google Fonts Material Icons</a>.'
                onLinkActivated: link => Qt.openUrlExternally(link)

                HoverHandler {
                    enabled: parent.hoveredLink !== ""
                    cursorShape: Qt.PointingHandCursor
                }
            }
        }

        Repeater {
            model: Layouts.defaults
            delegate: Item {
                required property var modelData

                width: parent.width
                height: childrenRect.height

                RowLayout {
                    width: parent.width
                    spacing: Theme.spacingS

                    property string iconName: modelData.icon

                    StringSetting {
                        Layout.preferredWidth: parent.width / 2
                        settingKey: modelData.name.toLowerCase() + "Label"
                        label: modelData.name
                        placeholder: modelData.name
                        defaultValue: modelData.name
                    }

                    CustomStringSetting {
                        Layout.preferredWidth: parent.width / 2
                        settingKey: modelData.name.toLowerCase() + "Icon"
                        label: "Icon"
                        icon: parent.iconName
                        placeholder: modelData.icon
                        defaultValue: modelData.icon
                        enabled: !root.useBuiltInIcons
                        opacity: root.useBuiltInIcons ? 0.5 : 1.0

                        onTextChanged: {
                            parent.iconName = text;
                        }
                    }
                }
            }
        }
    }
}
