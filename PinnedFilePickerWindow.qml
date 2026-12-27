import QtQuick
import Quickshell
import Quickshell.Io
import qs.sdk

PluginWindow {
    id: root

    property bool launched: false
    property bool responseHandled: false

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

    function handlePortalLine(line) {
        if (responseHandled || !String(line).includes("org.freedesktop.portal.Request.Response")) return;
        responseHandled = true;
        const match = String(line).match(/file:\/\/[^'"\s)>]+/);
        if (match) saveSelectedFile(match[0]);
        closePicker();
    }

    Component.onCompleted: Qt.callLater(function() {
        if (!launched) {
            launched = true;
            portalCall.running = true;
        }
    })

    Process {
        id: portalCall
        command: [
            "gdbus", "call", "--session",
            "--dest", "org.freedesktop.portal.Desktop",
            "--object-path", "/org/freedesktop/portal/desktop",
            "--method", "org.freedesktop.portal.FileChooser.OpenFile",
            "", root.plugin ? root.plugin.t("picker_title", "Choose a file to pin") : "Choose a file to pin", "{}"
        ]
        stdout: SplitParser {
            onRead: line => {
                const match = String(line).match(/\('(\/org\/freedesktop\/portal\/desktop\/request\/[^']+)'/);
                if (match) {
                    portalMonitor.command = [
                        "gdbus", "monitor", "--session",
                        "--dest", "org.freedesktop.portal.Desktop",
                        "--object-path", match[1]
                    ];
                    portalMonitor.running = true;
                } else if (String(line).length) {
                    console.warn("Pinned Files: no se pudo abrir el selector Ski:", line);
                    root.closePicker();
                }
            }
        }
        onExited: code => {
            if (code !== 0 && !root.responseHandled) root.closePicker();
        }
    }

    Process {
        id: portalMonitor
        stdout: SplitParser {
            onRead: line => root.handlePortalLine(line)
        }
    }
}
