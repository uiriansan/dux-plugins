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
                width: viewport.width * modelData.w
                height: viewport.height * modelData.h
                radius: Math.min(root.width / 10, 6)
                z: modelData.z || 0
                opacity: modelData.opacity ?? 1.0
                color: modelData.accent ? Qt.alpha(Theme.primary, root.isHovered || root.isSelected ? 0.95 : 0.60) : Qt.alpha(Theme.surfaceText, root.isHovered ? 0.75 : 0.5)
                border.color: modelData.accent ? Qt.alpha(Theme.primary, root.isSelected || root.isHovered ? 1.0 : 0.75) : Qt.alpha(Theme.outline, 1.0)
                border.width: 1
            }
        }
    }
}
