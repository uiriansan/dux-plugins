import QtQuick

Item {
    id: root
    property var layoutID: null

    signal submitted(string name, var layoutID)
    signal dismiss

    function open(id) {
        layoutID = id;
        dialogLoader.active = true;
    }

    Loader {
        id: dialogLoader
        active: false
        asynchronous: true
        source: "PresetForm.qml"
        onLoaded: item.open(root.layoutID)
    }

    Connections {
        target: dialogLoader.item

        function onSubmitted(name, layoutID) {
            root.submitted(name, layoutID);
        }
        function onDismiss() {
            dialogLoader.active = false;
            root.dismiss();
        }
    }
}
