import QtQuick
import QtQuick.Layouts
import qs.sdk

SettingsPage {
    id: root

    property var pinItems: []

    function loadPins() {
        let parsed = [];
        try {
            parsed = JSON.parse(String(plugin ? plugin.setting("pinsJson", "[]") : "[]"));
        } catch (e) {
            parsed = [];
        }
        if (!Array.isArray(parsed)) parsed = [];
        pinItems = parsed.length ? parsed : [{ path: "", x: 80, y: 150 }];
    }

    function savePins(next) {
        pinItems = next;
        plugin.setSetting("pinsJson", JSON.stringify(next));
    }

    function chooseFile(index) {
        if (!plugin) return;
        plugin.setSetting("pendingPickerIndex", String(index));
        plugin.windows.open("file-picker");
    }

    function addPin() {
        let next = pinItems.slice();
        if (next.length >= 32) return;
        next.push({ path: "", x: 80 + (next.length % 3) * 280, y: 150 + Math.floor(next.length / 3) * 230 });
        savePins(next);
    }

    function removePin(index) {
        let next = pinItems.slice();
        next.splice(index, 1);
        if (!next.length) next.push({ path: "", x: 80, y: 150 });
        savePins(next);
    }

    function urlFor(path) {
        if (String(path).startsWith("file://")) return String(path);
        return "file://" + encodeURI(String(path));
    }

    function isImage(path) {
        return /\.(png|jpe?g|gif|webp|bmp|svg)$/i.test(String(path));
    }

    function hasSelectedFiles() {
        return pinItems.some(item => String(item.path || "").trim().length > 0);
    }

    Component.onCompleted: {
        loadPins();
        if (hasSelectedFiles() && plugin) plugin.windows.open("pins");
    }

    Connections {
        target: root.plugin
        ignoreUnknownSignals: true
        function onSettingsChanged() {
            root.loadPins();
            if (root.hasSelectedFiles()) root.plugin.windows.open("pins");
        }
    }

    Text {
        Layout.fillWidth: true
        text: "Archivos fijados"
        color: ThemeBackend.text
        font.family: ThemeBackend.fontFamily
        font.pixelSize: plugin.s(18)
        font.bold: true
    }

    PluginCard {
        Layout.fillWidth: true
        implicitHeight: intro.implicitHeight + plugin.s(24)
        baseColor: Qt.alpha(ThemeBackend.surface1, 0.28)

        Text {
            id: intro
            anchors.fill: parent
            anchors.margins: plugin.s(12)
            text: "Elige imágenes o GIFs con el explorador del sistema. Cada archivo se mostrará como una ventana flotante en el escritorio; puedes añadir hasta 32."
            color: ThemeBackend.subtext0
            font.family: ThemeBackend.fontFamily
            font.pixelSize: plugin.s(12)
            wrapMode: Text.Wrap
            verticalAlignment: Text.AlignVCenter
        }
    }

    Repeater {
        model: root.pinItems

        delegate: PluginCard {
            id: pinRow
            required property int index
            required property var modelData
            Layout.fillWidth: true
            implicitHeight: plugin.s(96)
            baseColor: Qt.alpha(ThemeBackend.surface1, 0.32)

            property string pinPath: modelData.path || ""

            RowLayout {
                anchors.fill: parent
                anchors.margins: plugin.s(10)
                spacing: plugin.s(12)

                Rectangle {
                    Layout.preferredWidth: plugin.s(72)
                    Layout.preferredHeight: plugin.s(72)
                    radius: ThemeBackend.borderRadius
                    color: Qt.alpha(ThemeBackend.surface2, 0.45)
                    border.width: 1
                    border.color: Qt.alpha(ThemeBackend.surface2, 0.7)
                    clip: true

                    AnimatedImage {
                        anchors.fill: parent
                        anchors.margins: plugin.s(3)
                        visible: root.isImage(pinRow.pinPath)
                        source: visible && pinRow.pinPath.length ? root.urlFor(pinRow.pinPath) : ""
                        fillMode: Image.PreserveAspectFit
                        asynchronous: true
                    }

                    Text {
                        anchors.fill: parent
                        anchors.margins: plugin.s(6)
                        visible: !root.isImage(pinRow.pinPath)
                        text: pinRow.pinPath.length ? pinRow.pinPath.split("/").pop() : "Sin archivo"
                        color: ThemeBackend.subtext0
                        font.family: ThemeBackend.fontFamily
                        font.pixelSize: plugin.s(9)
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        wrapMode: Text.Wrap
                        elide: Text.ElideMiddle
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: plugin.s(6)

                    Text {
                        Layout.fillWidth: true
                        text: pinRow.pinPath.length ? pinRow.pinPath : "Selecciona una imagen, GIF u otro archivo"
                        color: pinRow.pinPath.length ? ThemeBackend.text : ThemeBackend.subtext0
                        font.family: ThemeBackend.fontFamily
                        font.pixelSize: plugin.s(11)
                        elide: Text.ElideMiddle
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: plugin.s(8)

                        PluginButton {
                            text: pinRow.pinPath.length ? "Cambiar archivo" : "Elegir archivo"
                            icon: "󰉋"
                            onClicked: root.chooseFile(pinRow.index)
                        }

                        PluginButton {
                            text: "Quitar"
                            visible: root.pinItems.length > 1 || pinRow.pinPath.length > 0
                            onClicked: root.removePin(pinRow.index)
                        }
                    }
                }
            }
        }
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: plugin.s(8)

        PluginButton {
            text: "Añadir archivo"
            icon: "󰐕"
            visible: root.pinItems.length < 32
            onClicked: root.chooseFile(root.pinItems.length - 1)
        }

        PluginButton {
            text: "Mostrar u ocultar en el escritorio"
            onClicked: root.plugin.windows.toggle("pins")
        }
    }
}
