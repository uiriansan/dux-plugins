import QtQuick
import QtQuick.Layouts
import qs.Common
import qs.DCommon.Widgets
import Quickshell

StyledRect {
    id: root

    property bool isSelected: false
    property string layoutID: ""
    property string layoutName: ""
    property string iconName: ""

    height: width
    radius: Theme.cornerRadius
    color: mouseArea.containsMouse ? Theme.surfaceContainerHighest : Theme.surfaceContainerHigh
    border.width: isSelected ? 2 : 0
    border.color: Qt.alpha(Theme.primary, 0.95)

    ColumnLayout {
        anchors.fill: parent

        DIcon {
            visible: !(pluginData.popoutUseBuiltInIcons ?? true)
            name: root.iconName
            size: Theme.iconSize * 1.25
            color: Theme.primary
            Layout.topMargin: 10
            Layout.alignment: Qt.AlignHCenter
        }

        LayoutIcon {
            visible: pluginData.popoutUseBuiltInIcons ?? true
            layoutID: root.layoutID
            isHovered: mouseArea.containsMouse
            isSelected: root.isSelected
            Layout.preferredWidth: parent.width - 10
            Layout.preferredHeight: Layout.preferredWidth * (3 / 4)
            Layout.alignment: Qt.AlignHCenter
        }

        StyledText {
            width: parent.width
            text: root.layoutName
            font.pixelSize: Theme.fontSizeSmall
            color: Theme.primary
            maximumLineCount: 2
            wrapMode: Text.WordWrap
            elide: Text.ElideRight
            Layout.fillWidth: true
            Layout.bottomMargin: 10
            horizontalAlignment: Text.AlignHCenter
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        onClicked: {
            Quickshell.execDetached(["umbriel", "msg", "workspace-set-layout", root.layoutID]);

            if (pluginData.popoutCloseOnLayoutSelect)
                popoutContent.closePopout();
        }
    }
}

