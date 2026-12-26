import QtQuick
import QtQuick.Layouts
import qs.Common
import qs.Services
import qs.Widgets
import Quickshell
import qs.DCommon.Widgets
import qs.Modules.Plugins

import "Layouts.js" as Layouts
import "Utils.js" as Utils

PluginComponent {
    id: root

    layerNamespacePlugin: "umbriel-layout-helper"

    property int iconSize: Theme.iconSizeSmall

    property var focusedWorkspace: UmbrielService.workspaces.find(ws => ws.focused)
    property int focusedWorkspaceIndex: focusedWorkspace?.index
    property string focusedWorkspaceID: focusedWorkspace?.named ? focusedWorkspace?.name : "Workspace " + focusedWorkspaceIndex
    property string focusedWorkspaceLayoutID: (focusedWorkspace?.layout ?? "unknown").toLowerCase()

    readonly property string barOutputName: root.parentScreen?.name ?? root.surfaceContext?.screen?.name ?? ""
    property var barWorkspace: UmbrielService.workspaces.find(ws => ws.active && ws.output === barOutputName)
    property int barWorkspaceIndex: barWorkspace?.index
    property string barWorkspaceID: barWorkspace?.named ? barWorkspace?.name : "Workspace " + barWorkspaceIndex
    property string barWorkspaceLayoutID: (barWorkspace?.layout ?? "unknown").toLowerCase()

    readonly property string layoutID: pluginData.layoutFollowFocus ? focusedWorkspaceLayoutID : barWorkspaceLayoutID
    readonly property string defaultLayoutLabel: Layouts.defaults.find(l => l.id === layoutID)?.name || "Unknown"
    readonly property string layoutLabelKey: Utils.toCammelCase(layoutID) + "Label"
    readonly property string layoutLabel: pluginData[layoutLabelKey] || defaultLayoutLabel
    readonly property string iconNameKey: Utils.toCammelCase(layoutID) + "Icon"
    readonly property string defaultIconName: Layouts.defaults.find(l => l.id === layoutID)?.icon || "grid_view"
    readonly property string iconName: pluginData[iconNameKey] || defaultIconName
    readonly property int workspaceIndex: pluginData.layoutFollowFocus ? focusedWorkspaceIndex : barWorkspaceIndex
    readonly property string workspaceName: pluginData.layoutFollowFocus ? focusedWorkspaceID : barWorkspaceID
    readonly property string shortWorkspaceName: pluginData.layoutFollowFocus ? "WS " + focusedWorkspaceIndex : "WS " + barWorkspaceIndex

    readonly property string outputName: (pluginData.layoutFollowFocus ? focusedWorkspace?.output : barOutputName) ?? ""
    readonly property bool workspaceNamed: (pluginData.layoutFollowFocus ? focusedWorkspace?.named : barWorkspace?.named) ?? false

    readonly property string finalWorkspaceLabelHorizontal: pluginData.workspaceLabelType === "index" ? workspaceIndex.toString() : (pluginData.workspaceLabelType === "short" ? shortWorkspaceName : workspaceName)
    readonly property string finalWorkspaceLabelVertical: pluginData.workspaceLabelType === "index" ? workspaceIndex.toString() : (pluginData.workspaceLabelType === "short" ? shortWorkspaceName : shortWorkspaceName)

    function getWidgetLabel(short = false, maxLength = pluginData.maxLabelLength || 25) {
        return Utils.renderTemplateString(pluginData.labelTemplate ?? "", Utils.templateStringDataObj({
            layoutID,
            layoutName: layoutLabel,
            workspaceIndex,
            workspaceName,
            outputName
        }), workspaceNamed, short, maxLength);
    }

    horizontalBarPill: Component {
        id: hpill
        Row {
            visible: CompositorService.isUmbriel
            spacing: Theme.spacingXS

            DIcon {
                visible: (pluginData.displayIcon ?? true) && !(pluginData.widgetUseBuiltInIcons ?? true)
                name: root.iconName
                size: Number(pluginData.widgetIconSize) || root.iconSize
                color: Theme.primary
                anchors.verticalCenter: parent.verticalCenter
            }

            LayoutIcon {
                visible: (pluginData.displayIcon ?? true) && (pluginData.widgetUseBuiltInIcons ?? true)
                layoutID: root.layoutID
                isHovered: true
                isSelected: true
                width: Number(pluginData.widgetIconSize) || root.iconSize
                height: width * (3 / 4)
                anchors.verticalCenter: parent.verticalCenter
            }

            StyledText {
                visible: pluginData.displayLabel ?? true
                text: root.getWidgetLabel()
                font.pixelSize: Number(pluginData.widgetLabelSize) || Theme.fontSizeSmall
                color: Theme.surfaceText
                wrapMode: Text.NoWrap
                textFormat: Text.RichText
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    verticalBarPill: Component {
        id: vpill

        // Ugly ass code incoming...
        Column {
            id: vpillColumn
            visible: CompositorService.isUmbriel
            spacing: vpillLabel.orientation === "h" ? 2 : Theme.spacingXS

            DIcon {
                visible: (pluginData.displayIcon ?? true) && !(pluginData.widgetUseBuiltInIcons ?? true)
                name: root.iconName
                size: Number(pluginData.widgetIconSize) || root.iconSize
                color: Theme.primary
                anchors.horizontalCenter: vpillColumn.horizontalCenter
            }

            LayoutIcon {
                visible: (pluginData.displayIcon ?? true) && (pluginData.widgetUseBuiltInIcons ?? true)
                layoutID: root.layoutID
                isHovered: false
                isSelected: true
                width: Number(pluginData.widgetIconSize) || root.iconSize
                height: width * (3 / 4)
                anchors.horizontalCenter: vpillColumn.horizontalCenter
            }

            Item {
                width: vpillColumn.width
                visible: pluginData.displayLabel ?? true
                height: vpillLabel.orientation === "h" ? vpillLabel.implicitHeight : vpillLabel.implicitWidth
                anchors.horizontalCenter: vpillColumn.horizontalCenter

                StyledText {
                    id: vpillLabel

                    readonly property string orientation: pluginData.labelOrientation || "h"

                    width: orientation === "h" ? barThickness - 5 : contentWidth
                    horizontalAlignment: Text.AlignHCenter
                    wrapMode: Text.NoWrap
                    elide: Text.ElideNone
                    clip: true
                    font.pixelSize: Number(pluginData.widgetLabelSize) || Theme.fontSizeSmall
                    color: Theme.surfaceText
                    textFormat: Text.RichText
                    rotation: orientation === "vl" ? -90 : (orientation === "vr" ? 90 : 0)
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.centerIn: parent

                    onFontChanged: updateLabelTruncate()
                    onOrientationChanged: updateLabelTruncate()
                    Component.onCompleted: updateLabelTruncate()

                    TextMetrics {
                        id: vpillMetrics
                        font: vpillLabel.font
                    }

                    property string label: root.getWidgetLabel(true)
                    onLabelChanged: updateLabelTruncate()

                    function updateLabelTruncate() {
                        // Truncate the label without slicing characters in half nor adding elide

                        const chars = Array.from(label);

                        if (vpillLabel.orientation !== "h") {
                            vpillLabel.text = label;
                            return;
                        }

                        while (chars.length > 0) {
                            vpillMetrics.text = chars.join("");
                            if (vpillMetrics.advanceWidth <= vpillLabel.width) {
                                vpillLabel.text = vpillMetrics.text;
                                return;
                            }
                            chars.pop();
                        }
                        vpillLabel.text = "";
                    }
                }
            }
        }
    }

    popoutContent: Component {
        PopoutComponent {
            id: popoutContent
            width: parent.width
            spacing: 20

            Column {
                width: parent.width
                spacing: 10

                RowLayout {
                    width: parent.width

                    StyledText {
                        text: "Layouts"
                        font.pixelSize: Theme.fontSizeMedium
                        font.weight: Theme.fontWeightMedium
                        color: Theme.surfaceText
                        Layout.fillWidth: true
                    }

                    Text {
                        textFormat: Text.RichText
                        text: `<span style="font-weight: bold;">${Utils.strTruncate(workspaceName, 25)}</span> on <span style="font-weight: bold;">${Utils.strTruncate(barOutputName, 20)}</span>`
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.surfaceText
                    }
                }

                DGridView {
                    width: parent.width
                    height: popoutContent.width / 4 - Theme.spacingXS
                    cellWidth: popoutContent.width / 4
                    cellHeight: cellWidth
                    model: Layouts.defaults

                    delegate: LayoutGridItem {
                        isSelected: root.layoutID === modelData.id
                        layoutID: modelData.id
                        layoutName: modelData.name
                        iconName: modelData.icon
                        width: popoutContent.width / 4 - Theme.spacingXS
                    }
                }
            }

            Column {
                width: parent.width
                spacing: 10
                visible: pluginData.popoutSectionsPresets ?? true

                RowLayout {
                    width: parent.width

                    StyledText {
                        width: parent.width
                        text: layoutLabel + " Presets"
                        font.pixelSize: Theme.fontSizeMedium
                        font.weight: Theme.fontWeightMedium
                        color: Theme.surfaceText
                        Layout.fillWidth: true
                    }

                    DButton {
                        iconName: "new_window"
                        text: "Save current"

                        onClicked: root.openPresetDialog()
                    }
                }

                DGridView {
                    width: parent.width
                    height: popoutContent.width / 4 - Theme.spacingXS
                    cellWidth: popoutContent.width / 4
                    cellHeight: cellWidth

                    model: Layouts.defaults

                    delegate: StyledRect {
                        property bool isActiveLayout: layoutID === modelData.id
                        width: popoutContent.width / 4 - Theme.spacingXS
                        height: width
                        radius: Theme.cornerRadius
                        color: layoutMouse.containsMouse ? Theme.surfaceContainerHighest : Theme.surfaceContainerHigh
                        border.width: isActiveLayout ? 2 : 0
                        border.color: Theme.outline

                        ColumnLayout {
                            anchors.fill: parent

                            DIcon {
                                name: modelData.icon
                                size: Theme.iconSize * 1.25
                                color: isActiveLayout ? Theme.primary : Theme.surfaceText
                                opacity: isActiveLayout ? 1.0 : 0.7
                                Layout.topMargin: 10
                                Layout.alignment: Qt.AlignHCenter
                            }

                            StyledText {
                                width: parent.width
                                text: modelData.name
                                font.pixelSize: Theme.fontSizeSmall
                                color: isActiveLayout ? Theme.primary : Theme.surfaceText
                                opacity: isActiveLayout ? 1.0 : 0.7
                                maximumLineCount: 2
                                wrapMode: Text.WordWrap
                                elide: Text.ElideRight
                                Layout.fillWidth: true
                                Layout.bottomMargin: 10
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }

                        MouseArea {
                            id: layoutMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor

                            onClicked: event => {
                                Quickshell.execDetached(["umbriel", "msg", "workspace-set-layout", modelData.name.toLowerCase()]);
                            // popoutColumn.closePopout();
                            }
                        }
                    }
                }
            }
        }
    }

    popoutWidth: 400
    popoutHeight: 500

    function openPresetDialog() {
        presetDialog.open(root.layoutID);
        closePopoutImmediately();
    }

    PresetDialog {
        id: presetDialog

        onSubmitted: (name, layoutID) => {
            console.error(name, layoutID);
            root.triggerPopout();
        }
        onDismiss: {}
    }
}
