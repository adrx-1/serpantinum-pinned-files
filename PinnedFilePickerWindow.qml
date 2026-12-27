import QtQuick
import QtQuick.Dialogs as Dialogs
import Quickshell
import qs.sdk

PluginWindow {
    id: root

    property bool launched: false

    width: 1
    height: 1
    color: "transparent"
    layer: "overlay"
    keyboardFocus: false

    function closePicker() {
        if (plugin) plugin.windows.close("file-picker");
    }

    function localPath(url) {
        const value = String(url);
        return value.startsWith("file://") ? decodeURIComponent(value.substring(7)) : value;
    }

    function saveSelectedFile(url) {
        if (!plugin || !url || String(url).length === 0) return;

        let pins = [];
        try {
            pins = JSON.parse(String(plugin.setting("pinsJson", "[]")));
        } catch (e) {
            pins = [];
        }
        if (!Array.isArray(pins)) pins = [];

        let target = Number(plugin.setting("pendingPickerIndex", "0"));
        if (!Number.isInteger(target) || target < 0 || target >= 32) target = 0;
        while (pins.length <= target) pins.push({ path: "", x: 80 + (pins.length % 3) * 280, y: 150 + Math.floor(pins.length / 3) * 230 });

        const item = Object.assign({}, pins[target] || {});
        item.path = localPath(url);
        if (item.x === undefined) item.x = 80 + (target % 3) * 280;
        if (item.y === undefined) item.y = 150 + Math.floor(target / 3) * 230;
        pins[target] = item;

        if (target === pins.length - 1 && pins.length < 32)
            pins.push({ path: "", x: 80 + (pins.length % 3) * 280, y: 150 + Math.floor(pins.length / 3) * 230 });

        plugin.setSetting("pinsJson", JSON.stringify(pins));
    }

    Component.onCompleted: Qt.callLater(function() {
        if (!launched) {
            launched = true;
            fileDialog.open();
        }
    })

    Dialogs.FileDialog {
        id: fileDialog
        title: "Selecciona un archivo para fijar"
        fileMode: Dialogs.FileDialog.OpenFile
        currentFolder: String(root.plugin ? root.plugin.setting("pickerFolder", "file://" + (Quickshell.env("HOME") || "/")) : "file:///home")
        nameFilters: ["Archivos compatibles (*.png *.jpg *.jpeg *.gif *.webp *.bmp *.svg)", "Todos los archivos (*)"]

        onAccepted: {
            root.saveSelectedFile(selectedFile);
            if (root.plugin) root.plugin.setSetting("pickerFolder", String(currentFolder));
            root.closePicker();
        }
        onRejected: {
            if (root.plugin) root.plugin.setSetting("pickerFolder", String(currentFolder));
            root.closePicker();
        }
    }
}
