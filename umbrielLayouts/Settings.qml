import QtQuick
import qs.Common
import qs.Modules.Plugins
import qs.DCommon.Widgets
import qs.Modules.Settings.Widgets

PluginSettings {
    id: root
    pluginId: "umbrielLayoutHelper"

    Column {
        width: parent.width
        spacing: 20

        DButtonGroup {
            id: settingsTabs

            property var tabs: [
                {
                    id: "widget",
                    text: "Bar Widget",
                    icon: ""
                },
                {
                    id: "popout",
                    text: "Popout",
                    icon: ""
                },
                {
                    id: "layouts",
                    text: "Layouts",
                    icon: ""
                },
                {
                    id: "presets",
                    text: "Presets",
                    icon: ""
                },
            ]

            readonly property string selectedTab: tabs[currentIndex]?.id ?? "widget"

            width: parent.width
            compactLayout: true
            fillWidth: true
            selectionMode: "single"
            size: "small"
            arrowKeysSelect: false
            checkEnabled: false

            model: tabs
            currentIndex: 0

            onSelectionChanged: (index, selected) => {
                if (selected)
                    currentIndex = index;
            }
        }

        property bool useBuiltInIcons: widgetSettings.useBuiltInIcons && popoutSettings.useBuiltInIcons

        WidgetSettings {
            id: widgetSettings
            width: parent.width
            visible: settingsTabs.selectedTab === "widget"
        }
        PopoutSettings {
            id: popoutSettings
            width: parent.width
            visible: settingsTabs.selectedTab === "popout"
        }
        LayoutsSettings {
            id: layoutsSettings
            width: parent.width
            visible: settingsTabs.selectedTab === "layouts"
        }
        PresetsSettings {
            id: presetsSettings
            width: parent.width
            visible: settingsTabs.selectedTab === "presets"
        }
    }

    // Column {
    //     Repeater {
    //         model: root.overridesModel
    //
    //         delegate: Rectangle {
    //             id: overrideItem
    //             required property var modelData
    //
    //             width: overridesList.width
    //             height: 48
    //             radius: Theme.cornerRadius
    //             color: SettingsMetrics.controlColor
    //             border.width: 0
    //
    //             StyledText {
    //                 anchors.left: parent.left
    //                 anchors.right: removeOverrideBtn.left
    //                 anchors.leftMargin: Theme.spacingM
    //                 anchors.rightMargin: Theme.spacingM
    //                 anchors.verticalCenter: parent.verticalCenter
    //                 text: overrideItem.modelData.raw + "  →  " + overrideItem.modelData.label
    //                 font.pixelSize: Theme.fontSizeMedium
    //                 color: Theme.surfaceText
    //                 elide: Text.ElideRight
    //             }
    //
    //             DActionButton {
    //                 id: removeOverrideBtn
    //                 anchors.right: parent.right
    //                 anchors.rightMargin: Theme.spacingS
    //                 anchors.verticalCenter: parent.verticalCenter
    //                 iconName: "close"
    //                 Accessible.name: "Remove"
    //                 iconSize: 16
    //                 buttonSize: 32
    //                 circular: true
    //                 iconColor: Theme.error
    //             }
    //         }
    //     }
    // }

    property bool modalOpened: false

    ModalWindow {
        active: root.modalOpened
        output: root.parentScreen
        onClose: root.modalOpened = false
    }
}
