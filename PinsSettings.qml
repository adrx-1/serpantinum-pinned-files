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

    function setPath(index, path) {
        let next = pinItems.slice();
        let item = Object.assign({}, next[index] || {});
        item.path = String(path).trim();
        if (item.x === undefined) item.x = 80 + (index % 3) * 280;
        if (item.y === undefined) item.y = 150 + Math.floor(index / 3) * 230;
        next[index] = item;
        if (item.path.length && index === next.length - 1 && next.length < 32)
            next.push({ path: "", x: 80 + (next.length % 3) * 280, y: 150 + Math.floor(next.length / 3) * 230 });
        savePins(next);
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

    Component.onCompleted: loadPins()

    Connections {
        target: root.plugin
        ignoreUnknownSignals: true
        function onSettingsChanged() { root.loadPins(); }
    }

    Text {
        Layout.fillWidth: true
        text: "Archivos fijados"
        color: ThemeBackend.text
        font.pixelSize: plugin.s(18)
        font.bold: true
    }

    Text {
        Layout.fillWidth: true
        text: "Añade una ruta para ver su vista previa. En el escritorio, arrastra con el botón izquierdo para mover y con el derecho para cambiar el tamaño. El clic derecho sin arrastrar no oculta los archivos. Usa el botón de abajo para mostrar u ocultar la capa completa. Puedes fijar hasta 32 archivos."
        color: ThemeBackend.subtext0
        font.pixelSize: plugin.s(12)
        wrapMode: Text.Wrap
    }

    Repeater {
        model: root.pinItems

        delegate: PluginCard {
            id: pinRow
            required property int index
            required property var modelData
            Layout.fillWidth: true
            implicitHeight: plugin.s(146)
            baseColor: ThemeBackend.surface0

            property string pinPath: modelData.path || ""

            RowLayout {
                anchors.fill: parent
                anchors.margins: plugin.s(10)
                spacing: plugin.s(10)

                Rectangle {
                    Layout.preferredWidth: plugin.s(118)
                    Layout.preferredHeight: plugin.s(118)
                    radius: plugin.s(8)
                    color: "#24131b27"
                    clip: true

                    AnimatedImage {
                        anchors.fill: parent
                        anchors.margins: plugin.s(4)
                        visible: root.isImage(pinRow.pinPath)
                        source: visible && pinRow.pinPath.length ? root.urlFor(pinRow.pinPath) : ""
                        fillMode: Image.PreserveAspectFit
                        asynchronous: true
                    }

                    Text {
                        anchors.fill: parent
                        anchors.margins: plugin.s(8)
                        visible: !root.isImage(pinRow.pinPath)
                        text: pinRow.pinPath.length ? pinRow.pinPath.split("/").pop() : "Vista previa"
                        color: ThemeBackend.text
                        font.pixelSize: plugin.s(12)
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
                        text: "Ruta del archivo"
                        color: ThemeBackend.text
                        font.pixelSize: plugin.s(12)
                    }

                    PluginInput {
                        id: pathInput
                        Layout.fillWidth: true
                        plugin: root.plugin
                        text: pinRow.pinPath
                        placeholderText: "/ruta/a/imagen.gif"
                        onAccepted: root.setPath(pinRow.index, text)
                        onHasFocusChanged: if (!hasFocus && text.trim() !== pinRow.pinPath) root.setPath(pinRow.index, text)
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        Text {
                            Layout.fillWidth: true
                            text: pinRow.pinPath.length ? pinRow.pinPath.split("/").pop() : "Escribe o pega una ruta y pulsa Intro"
                            color: ThemeBackend.subtext0
                            font.pixelSize: plugin.s(10)
                            elide: Text.ElideMiddle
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

    PluginButton {
        Layout.alignment: Qt.AlignLeft
        text: "Mostrar u ocultar archivos fijados"
        onClicked: root.plugin.windows.toggle("pins")
    }

    PluginButton {
        Layout.alignment: Qt.AlignLeft
        text: "Añadir otro archivo"
        icon: "󰐕"
        visible: root.pinItems.length < 32
        onClicked: root.addPin()
    }
}
