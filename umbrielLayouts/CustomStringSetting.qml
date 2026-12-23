import QtQuick
import qs.Common
import QtQuick.Layouts
import qs.DCommon.Widgets

Column {
    id: root

    required property string settingKey
    required property string label
    required property string icon
    property string description: ""
    property string placeholder: ""
    property string defaultValue: ""
    property string value: defaultValue

    readonly property alias text: textField.text

    width: parent.width
    spacing: Theme.spacingS

    property bool isInitialized: false

    function findSettings(item) {
        while (item) {
            if (item.saveValue !== undefined && item.loadValue !== undefined)
                return item;
            item = item.parent;
        }
        return null;
    }

    function loadValue() {
        const settings = findSettings(root.parent);
        if (settings && settings.pluginService) {
            const loadedValue = settings.loadValue(settingKey, defaultValue);
            if (textField.activeFocus && isInitialized)
                return;
            value = loadedValue;
            textField.text = loadedValue;
            isInitialized = true;
        }
    }

    Component.onCompleted: {
        Qt.callLater(loadValue);
    }

    function commit() {
        if (!isInitialized)
            return;
        if (textField.text === value)
            return;
        value = textField.text;
        const settings = root.findSettings(root.parent);
        if (settings)
            settings.saveValue(settingKey, value);
    }

    StyledText {
        text: root.label
        font.pixelSize: Theme.fontSizeMedium
        font.weight: Theme.fontWeightMedium
        color: Theme.surfaceText
    }

    StyledText {
        text: root.description
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        width: parent.width
        wrapMode: Text.WordWrap
        visible: root.description !== ""
    }

    RowLayout {
        width: parent.width
        spacing: Theme.spacingS

        DTextField {
            id: textField
            Layout.fillWidth: true
            placeholderText: root.placeholder
            onEditingFinished: root.commit()
            onActiveFocusChanged: {
                if (!activeFocus)
                    root.commit();
            }
        }

        DIcon {
            name: root.icon
            size: Theme.iconSize
            color: Theme.primary
            Layout.alignment: Qt.AlignVCenter
        }
    }
}
