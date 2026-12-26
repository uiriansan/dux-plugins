import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.Common
import qs.DCommon.Widgets
import "Layouts.js" as Layouts

PanelWindow {
    id: root
    visible: root.surfaceVisible
    color: "transparent"
    anchors {
        top: true
        right: true
        bottom: true
        left: true
    }

    WlrLayershell.namespace: "umbriel-layout-helper"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: root.opened ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Ignore

    property bool opened: false
    property bool surfaceVisible: false
    property real animProgress: 0
    property int selectedLayoutIndex: 0
    readonly property string selectedLayoutID: layouts[selectedLayoutIndex].id
    readonly property string selectedLayoutName: layouts[selectedLayoutIndex].text

    signal submitted(string name, var layoutID)
    signal dismiss

    function open(id = layouts[0].id) {
        selectedLayoutIndex = layouts.findIndex(l => l.id === id) ?? 0;
        nameField.text = "";
        opened = true;
    }

    function save() {
        const name = nameField.text.trim();
        if (!name || name.length === 0)
            return;

        submitted(name, layoutID);
        opened = false;
    }

    readonly property var layouts: Layouts.defaults.map(layout => {
        const id = layout.id ?? "";
        const defaultText = layout.name ?? "";
        const text = pluginService.loadPluginData("umbrielLayoutHelper", id.toLowerCase() + "Label", defaultText);

        return {
            id,
            text
        };
    })

    Rectangle {
        anchors.fill: parent
        color: Theme.surface
        opacity: root.animProgress * 0.7

        MouseArea {
            anchors.fill: parent
            onClicked: root.opened = false
        }
    }

    Rectangle {
        id: dialog
        anchors.centerIn: parent
        width: Math.min(450, parent.width - 32)
        height: body.implicitHeight + 40
        radius: 10
        color: Theme.surface
        border.color: Theme.outline
        border.width: 2

        opacity: root.animProgress
        scale: root.opened ? 1 : 0.94

        Behavior on scale {
            NumberAnimation {
                duration: root.opened ? 200 : 150
                easing.type: root.opened ? Easing.OutBack : Easing.InCubic
                easing.overshoot: 1.2
            }
        }

        MouseArea {
            anchors.fill: parent
        }

        ColumnLayout {
            id: body
            anchors.fill: parent
            anchors.margins: Theme.spacingM
            spacing: Theme.spacingM

            RowLayout {
                id: header
                Layout.fillWidth: true
                Layout.preferredHeight: 30

                StyledText {
                    id: headerTitle

                    property var selectedLayout: root.selectedLayoutName.toLowerCase()

                    text: `New ${selectedLayout} preset`
                    font.pixelSize: Theme.fontSizeLarge
                    font.weight: Theme.fontWeightMedium
                    color: Theme.surfaceText
                    wrapMode: Text.NoWrap
                    Layout.alignment: Qt.AlignVCenter
                    Layout.fillWidth: true
                }

                DButton {
                    iconName: "close"
                    variant: "text"
                    iconSize: Theme.iconSizeMedium
                    iconColor: Theme.surfaceText
                    Layout.preferredWidth: Theme.iconSizeMedium * 1.5
                    Layout.preferredHeight: Theme.iconSizeMedium * 1.5

                    onClicked: root.opened = false
                }
            }

            ColumnLayout {
                id: content
                Layout.fillHeight: true
                Layout.fillWidth: true
                spacing: Theme.spacingXL

                DButtonGroup {
                    id: layoutSelect

                    Layout.fillWidth: true
                    compactLayout: true
                    fillWidth: true
                    selectionMode: "single"
                    size: "small"
                    arrowKeysSelect: false
                    checkEnabled: false

                    model: root.layouts
                    currentIndex: root.selectedLayoutIndex

                    onSelectionChanged: (index, selected) => {
                        if (selected) {
                            currentIndex = index;
                            root.selectedLayoutIndex = currentIndex;
                        }
                    }
                }

                DTextField {
                    id: nameField
                    Layout.fillWidth: true
                    textColor: Theme.surfaceText
                    labelText: "Preset name"
                    onAccepted: root.save()
                    outlined: true
                    maximumLength: 25

                    Component.onCompleted: {
                        if (root.opened)
                            forceActiveFocus();
                    }
                }
            }
        }
    }
    NumberAnimation {
        id: transitionAnim
        target: root
        property: "animProgress"
        duration: root.opened ? 220 : 160
        easing.type: root.opened ? Easing.OutCubic : Easing.InCubic

        onFinished: {
            if (!root.opened) {
                root.surfaceVisible = false;
                root.dismiss();
            } else
                nameField.forceActiveFocus();
        }
    }

    Shortcut {
        sequence: "Escape"
        enabled: root.opened
        onActivated: root.opened = false
    }

    onOpenedChanged: {
        transitionAnim.stop();

        if (opened) {
            surfaceVisible = true;
            transitionAnim.to = 1;
        } else {
            transitionAnim.to = 0;
            root.dismiss();
        }
        transitionAnim.start();
    }
}
