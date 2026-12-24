import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.Common
import qs.Widgets
import qs.DCommon.Widgets
import qs.Modules.Plugins

Loader {
    id: root

    property var output;
    property var modalWidth: 800
    property var modalHeight: 600
    signal close;

    sourceComponent: PanelWindow {
        id: modalWindow
        screen: root.output ?? Quickshell.screens[0]
        visible: root.active || closeAnimation.running

        property bool isOpen: root.active

        onIsOpenChanged: {
            if (isOpen) {
                closeAnimation.stop();
                openAnimation.start();
            } else {
                openAnimation.stop();
                closeAnimation.start();
            }
        }

        anchors {
            top: true
            bottom: true
            left: true
            right: true
        }

        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.namespace: "dms:plugins:my-custom-modal"
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
        color: "transparent"

        // Dimmed backdrop (click outside to close)
        Rectangle {
            anchors.fill: parent
            color: Theme.withAlpha("#000000", 0.5)

            MouseArea {
                anchors.fill: parent
                onClicked: root.close()
            }
        }

        // Centered modal card
        StyledRect {
            id: dialogCard
            anchors.centerIn: parent
            width: Math.max(root.modalWidth, root.output?.width / 1.05)
            height: Math.max(root.modalHeight, root.output?.height / 1.05)
            opacity: 0
            scale: 0.95
            radius: Theme.cornerRadiusLarge
            color: Theme.surfaceContainer
            border.color: Theme.outlineVariant
            border.width: 1

            // Prevent clicks inside card from hitting backdrop
            MouseArea { anchors.fill: parent }

            // Escape key to close
            focus: true
            Keys.onEscapePressed: root.close()

            ParallelAnimation {
                id: openAnimation
                NumberAnimation { target: dialogCard; property: "opacity"; to: 1; duration: 180; easing.type: Easing.OutCubic }
                NumberAnimation { target: dialogCard; property: "scale"; to: 1.0; duration: 180; easing.type: Easing.OutCubic }
            }

            ParallelAnimation {
                id: closeAnimation
                NumberAnimation { target: dialogCard; property: "opacity"; to: 0; duration: 140; easing.type: Easing.InCubic }
                NumberAnimation { target: dialogCard; property: "scale"; to: 0.95; duration: 140; easing.type: Easing.InCubic }
            }

            Column {
                anchors.fill: parent
                anchors.margins: Theme.spacingL
                spacing: Theme.spacingM

                StyledText {
                    text: I18n.trFor("myPlugin", "Custom Modal")
                    font.pixelSize: Theme.fontSizeLarge
                    font.weight: Font.Bold
                    color: Theme.surfaceText
                }

                DButton {
                    text: I18n.trFor("myPlugin", "Close")
                    onClicked: root.close()
                }
            }
        }
    }
}
