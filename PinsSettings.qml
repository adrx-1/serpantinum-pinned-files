import QtQuick
import QtQuick.Layouts
import QtMultimedia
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
        if (next.length >= 32 || (next.length && !String(next[next.length - 1].path || "").trim())) return;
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
        const value = String(path);
        if (value.startsWith("file://")) return value;
        return "file://" + value.split("/").map(part => encodeURIComponent(part)).join("/");
    }

    function isImage(path) {
        return /\.(png|jpe?g|gif|webp|bmp|svg)$/i.test(String(path));
    }

    function isVideo(path) {
        return /\.mp4$/i.test(String(path));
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

    PluginText {
        Layout.fillWidth: true
        text: plugin.t("settings_title", "Pinned files")
        color: plugin.theme.text
        font.pixelSize: plugin.s(18)
        font.bold: true
    }

    PluginCard {
        Layout.fillWidth: true
        implicitHeight: intro.implicitHeight + plugin.s(24)
        baseColor: Qt.alpha(plugin.theme.surface1, 0.28)

        PluginText {
            id: intro
            anchors.fill: parent
            anchors.margins: plugin.s(12)
            text: plugin.t("settings_intro", "Choose images, GIFs or MP4 videos with the system file picker. Each file appears as a floating desktop window; add up to 32.")
            color: plugin.theme.subtext0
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
            baseColor: Qt.alpha(plugin.theme.surface1, 0.32)

            property string pinPath: modelData.path || ""

            RowLayout {
                anchors.fill: parent
                anchors.margins: plugin.s(10)
                spacing: plugin.s(12)

                Rectangle {
                    Layout.preferredWidth: plugin.s(72)
                    Layout.preferredHeight: plugin.s(72)
                    radius: plugin.theme.borderRadius
                    color: Qt.alpha(plugin.theme.surface2, 0.45)
                    border.width: 1
                    border.color: Qt.alpha(plugin.theme.surface2, 0.7)
                    clip: true

                    AnimatedImage {
                        anchors.fill: parent
                        anchors.margins: plugin.s(3)
                        visible: root.isImage(pinRow.pinPath)
                        source: visible && pinRow.pinPath.length ? root.urlFor(pinRow.pinPath) : ""
                        fillMode: Image.PreserveAspectFit
                        asynchronous: true
                    }

                    Video {
                        anchors.fill: parent
                        anchors.margins: plugin.s(3)
                        visible: root.isVideo(pinRow.pinPath)
                        source: visible ? root.urlFor(pinRow.pinPath) : ""
                        autoPlay: true
                        loops: MediaPlayer.Infinite
                        muted: true
                        fillMode: VideoOutput.PreserveAspectCrop
                    }

                    PluginText {
                        anchors.fill: parent
                        anchors.margins: plugin.s(6)
                        visible: !root.isImage(pinRow.pinPath) && !root.isVideo(pinRow.pinPath)
                        text: pinRow.pinPath.length ? pinRow.pinPath.split("/").pop() : plugin.t("no_file", "No file")
                        color: plugin.theme.subtext0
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

                    PluginText {
                        Layout.fillWidth: true
                        text: pinRow.pinPath.length ? pinRow.pinPath : plugin.t("select_file", "Choose an image, GIF, video or other file")
                        color: pinRow.pinPath.length ? plugin.theme.text : plugin.theme.subtext0
                                        font.pixelSize: plugin.s(11)
                        elide: Text.ElideMiddle
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: plugin.s(8)

                        PluginButton {
                            text: pinRow.pinPath.length ? plugin.t("change_file", "Change file") : plugin.t("choose_file", "Choose file")
                            icon: "󰉋"
                            onClicked: root.chooseFile(pinRow.index)
                        }

                        PluginButton {
                            text: plugin.t("remove_file", "Remove")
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
            text: plugin.t("add_file", "Add file")
            icon: "󰐕"
            visible: root.pinItems.length < 32
            onClicked: { root.addPin(); root.chooseFile(root.pinItems.length - 1); }
        }

        PluginButton {
            text: plugin.t("toggle_pins", "Show or hide desktop pins")
            onClicked: root.plugin.windows.toggle("pins")
        }
    }
}
