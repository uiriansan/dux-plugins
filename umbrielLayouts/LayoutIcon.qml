/* Stolen from omarluq/DMSMangoWMLayoutManager <https://github.com/omarluq/DMSMangoWMLayoutManager/blob/main/MangoLayoutPreview.qml> */

import QtQuick
import qs.Common
import "./Layouts.js" as Layouts

Rectangle {
    id: root
    color: "transparent"

    property bool isSelected: false
    property bool isHovered: false
    property string layoutID: ""

    property var _iconData: Layouts.getIconDataFor(root.layoutID)
    clip: true

    Item {
        id: viewport
        anchors.fill: parent
        anchors.margins: Math.floor((root.implicitWidth || root.width) / 10)

        Repeater {
            model: _iconData

            delegate: Rectangle {
                x: viewport.width * modelData.x
                y: viewport.height * modelData.y
                width: viewport.width* modelData.w
                height: viewport.height* modelData.h
                radius: Math.min(root.width / 10, 6)
                z: modelData.z || 0
                opacity: modelData.opacity ?? 1.0
                color: modelData.accent ? Qt.alpha(Theme.primary, root.isSelected ? 0.75 : 0.35) : Qt.alpha(Theme.surfaceText, root.isHovered ? 0.2 : 0.1)
                border.color: modelData.accent ? Qt.alpha(Theme.primary, root.isSelected ? 0.95 : 0.55) : Qt.alpha(Theme.outline, 0.55)
                border.width: 1
            }
        }
    }
}
