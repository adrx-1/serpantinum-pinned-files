import QtQuick
import Quickshell
import QtMultimedia
import qs.sdk

PluginWindow {
    id: root

    layer: "overlay"
    exclusiveZone: -1
    keyboardFocus: false
    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }

    property var pinItems: []

    function loadPins() {
        let parsed = [];
        try {
            parsed = JSON.parse(String(plugin ? plugin.setting("pinsJson", "[]") : "[]"));
        } catch (e) {
            parsed = [];
        }
        if (!Array.isArray(parsed)) parsed = [];
        parsed = parsed.filter(item => item && typeof item === "object");
        if (parsed.length && parsed.length < 32 && String(parsed[parsed.length - 1].path || "").trim().length > 0) {
            parsed.push({ path: "", x: 80 + (parsed.length % 3) * 280, y: 150 + Math.floor(parsed.length / 3) * 230 });
        }
        pinItems = parsed.map((item, index) => Object.assign({}, item, { sourceIndex: index }))
                         .filter(item => String(item.path || "").trim().length > 0);
    }

    function savedCoordinate(value, fallback, maxPosition) {
        const number = Number(value);
        const coordinate = value !== undefined && value !== null && Number.isFinite(number) ? number : fallback;
        return Math.max(0, Math.min(Math.max(0, maxPosition), coordinate));
    }

    function pinRect(index) {
        if (index >= pinItems.length) return Qt.rect(0, 0, 0, 0);
        const item = pinItems[index];
        const imagePin = isImage(String(item.path || ""));
        const videoPin = isVideo(String(item.path || ""));
        const width = Number(item.width) || plugin.s(300);
        const height = Number(item.height) || plugin.s(imagePin || videoPin ? 220 : 70);
        const x = savedCoordinate(item.x, plugin.s(80) + (index % 3) * plugin.s(280), root.width - width);
        const y = savedCoordinate(item.y, plugin.s(150) + Math.floor(index / 3) * plugin.s(230), root.height - height);
        return Qt.rect(x, y, width, height);
    }

    function saveGeometry(sourceIndex, x, y, width, height) {
        let next = [];
        try {
            next = JSON.parse(String(plugin.setting("pinsJson", "[]")));
        } catch (e) {
            next = [];
        }
        if (!Array.isArray(next) || !next[sourceIndex]) return;
        next[sourceIndex] = Object.assign({}, next[sourceIndex], {
            x: Math.round(x), y: Math.round(y), width: Math.round(width), height: Math.round(height)
        });
        plugin.setSetting("pinsJson", JSON.stringify(next));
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

    Component.onCompleted: loadPins()

    Connections {
        target: root.plugin
        ignoreUnknownSignals: true
        function onSettingsChanged() { root.loadPins(); }
    }

    mask: Region {
        Region {
            x: root.pinRect(0).x
            y: root.pinRect(0).y
            width: root.pinRect(0).width
            height: root.pinRect(0).height
        }
        Region {
            x: root.pinRect(1).x
            y: root.pinRect(1).y
            width: root.pinRect(1).width
            height: root.pinRect(1).height
        }
        Region {
            x: root.pinRect(2).x
            y: root.pinRect(2).y
            width: root.pinRect(2).width
            height: root.pinRect(2).height
        }
        Region {
            x: root.pinRect(3).x
            y: root.pinRect(3).y
            width: root.pinRect(3).width
            height: root.pinRect(3).height
        }
        Region {
            x: root.pinRect(4).x
            y: root.pinRect(4).y
            width: root.pinRect(4).width
            height: root.pinRect(4).height
        }
        Region {
            x: root.pinRect(5).x
            y: root.pinRect(5).y
            width: root.pinRect(5).width
            height: root.pinRect(5).height
        }
        Region {
            x: root.pinRect(6).x
            y: root.pinRect(6).y
            width: root.pinRect(6).width
            height: root.pinRect(6).height
        }
        Region {
            x: root.pinRect(7).x
            y: root.pinRect(7).y
            width: root.pinRect(7).width
            height: root.pinRect(7).height
        }
        Region {
            x: root.pinRect(8).x
            y: root.pinRect(8).y
            width: root.pinRect(8).width
            height: root.pinRect(8).height
        }
        Region {
            x: root.pinRect(9).x
            y: root.pinRect(9).y
            width: root.pinRect(9).width
            height: root.pinRect(9).height
        }
        Region {
            x: root.pinRect(10).x
            y: root.pinRect(10).y
            width: root.pinRect(10).width
            height: root.pinRect(10).height
        }
        Region {
            x: root.pinRect(11).x
            y: root.pinRect(11).y
            width: root.pinRect(11).width
            height: root.pinRect(11).height
        }
        Region {
            x: root.pinRect(12).x
            y: root.pinRect(12).y
            width: root.pinRect(12).width
            height: root.pinRect(12).height
        }
        Region {
            x: root.pinRect(13).x
            y: root.pinRect(13).y
            width: root.pinRect(13).width
            height: root.pinRect(13).height
        }
        Region {
            x: root.pinRect(14).x
            y: root.pinRect(14).y
            width: root.pinRect(14).width
            height: root.pinRect(14).height
        }
        Region {
            x: root.pinRect(15).x
            y: root.pinRect(15).y
            width: root.pinRect(15).width
            height: root.pinRect(15).height
        }
        Region {
            x: root.pinRect(16).x
            y: root.pinRect(16).y
            width: root.pinRect(16).width
            height: root.pinRect(16).height
        }
        Region {
            x: root.pinRect(17).x
            y: root.pinRect(17).y
            width: root.pinRect(17).width
            height: root.pinRect(17).height
        }
        Region {
            x: root.pinRect(18).x
            y: root.pinRect(18).y
            width: root.pinRect(18).width
            height: root.pinRect(18).height
        }
        Region {
            x: root.pinRect(19).x
            y: root.pinRect(19).y
            width: root.pinRect(19).width
            height: root.pinRect(19).height
        }
        Region {
            x: root.pinRect(20).x
            y: root.pinRect(20).y
            width: root.pinRect(20).width
            height: root.pinRect(20).height
        }
        Region {
            x: root.pinRect(21).x
            y: root.pinRect(21).y
            width: root.pinRect(21).width
            height: root.pinRect(21).height
        }
        Region {
            x: root.pinRect(22).x
            y: root.pinRect(22).y
            width: root.pinRect(22).width
            height: root.pinRect(22).height
        }
        Region {
            x: root.pinRect(23).x
            y: root.pinRect(23).y
            width: root.pinRect(23).width
            height: root.pinRect(23).height
        }
        Region {
            x: root.pinRect(24).x
            y: root.pinRect(24).y
            width: root.pinRect(24).width
            height: root.pinRect(24).height
        }
        Region {
            x: root.pinRect(25).x
            y: root.pinRect(25).y
            width: root.pinRect(25).width
            height: root.pinRect(25).height
        }
        Region {
            x: root.pinRect(26).x
            y: root.pinRect(26).y
            width: root.pinRect(26).width
            height: root.pinRect(26).height
        }
        Region {
            x: root.pinRect(27).x
            y: root.pinRect(27).y
            width: root.pinRect(27).width
            height: root.pinRect(27).height
        }
        Region {
            x: root.pinRect(28).x
            y: root.pinRect(28).y
            width: root.pinRect(28).width
            height: root.pinRect(28).height
        }
        Region {
            x: root.pinRect(29).x
            y: root.pinRect(29).y
            width: root.pinRect(29).width
            height: root.pinRect(29).height
        }
        Region {
            x: root.pinRect(30).x
            y: root.pinRect(30).y
            width: root.pinRect(30).width
            height: root.pinRect(30).height
        }
        Region {
            x: root.pinRect(31).x
            y: root.pinRect(31).y
            width: root.pinRect(31).width
            height: root.pinRect(31).height
        }
    }

    Repeater {
        id: pinsRepeater
        model: root.pinItems

        delegate: Item {
            id: pinEntry
            required property int index
            required property var modelData
            property string pinPath: String(modelData.path || "")
            property bool imagePin: root.isImage(pinPath)
            property bool videoPin: root.isVideo(pinPath)
            property real sourceWidth: pin.sourceSize.width > 0 ? pin.sourceSize.width : plugin.s(300)
            property real sourceHeight: pin.sourceSize.height > 0 ? pin.sourceSize.height : plugin.s(220)
            property real maxImageWidth: plugin.s(300)
            property real maxImageHeight: plugin.s(220)
            property real fitScale: Math.min(maxImageWidth / sourceWidth, maxImageHeight / sourceHeight)

            x: root.savedCoordinate(modelData.x, plugin.s(80) + (index % 3) * plugin.s(280), root.width - width)
            y: root.savedCoordinate(modelData.y, plugin.s(150) + Math.floor(index / 3) * plugin.s(230), root.height - height)
            property real pinWidth: imagePin ? (Number(modelData.width) || sourceWidth * fitScale) : (Number(modelData.width) || plugin.s(300))
            property real pinHeight: imagePin ? (Number(modelData.height) || sourceHeight * fitScale) : (Number(modelData.height) || plugin.s(videoPin ? 220 : 70))
            width: pinWidth
            height: pinHeight

            AnimatedImage {
                id: pin
                visible: pinEntry.imagePin
                anchors.fill: parent
                source: visible ? root.urlFor(pinEntry.pinPath) : ""
                fillMode: Image.PreserveAspectFit
                asynchronous: true
                cache: true

                onSourceSizeChanged: {
                    if (!visible || sourceSize.width <= 0 || sourceSize.height <= 0) return
                    const storedWidth = Number(pinEntry.modelData.width) || pinEntry.maxImageWidth
                    const storedHeight = Number(pinEntry.modelData.height) || pinEntry.maxImageHeight
                    const fit = Math.min(storedWidth / sourceSize.width, storedHeight / sourceSize.height)
                    const exactWidth = sourceSize.width * fit
                    const exactHeight = sourceSize.height * fit
                    if (Math.abs(storedWidth - exactWidth) > 1 || Math.abs(storedHeight - exactHeight) > 1) {
                        root.saveGeometry(Number(pinEntry.modelData.sourceIndex), pinEntry.x, pinEntry.y, exactWidth, exactHeight)
                    }
                }
            }

            Video {
                id: video
                visible: pinEntry.videoPin
                anchors.fill: parent
                source: visible ? root.urlFor(pinEntry.pinPath) : ""
                autoPlay: true
                loops: MediaPlayer.Infinite
                muted: true
                fillMode: VideoOutput.PreserveAspectFit
            }

            Rectangle {
                id: fileCard
                anchors.fill: parent
                visible: (!pinEntry.imagePin && !pinEntry.videoPin) || pin.status === Image.Error || (pinEntry.videoPin && video.error !== MediaPlayer.NoError)
                color: plugin.theme.surface0
                radius: plugin.theme.borderRadius
                border.width: plugin.s(1)
                border.color: plugin.theme.surface2
            }

            PluginText {
                visible: fileCard.visible
                anchors.fill: parent
                anchors.margins: plugin.s(10)
                text: pinEntry.pinPath.split("/").pop()
                color: plugin.theme.text
                font.pixelSize: plugin.s(16)
                font.bold: true
                elide: Text.ElideMiddle
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.Wrap
            }

            Rectangle {
                id: resizeOutline
                z: 2
                anchors.fill: parent
                visible: interaction.pressed && interaction.actionButton === Qt.RightButton
                color: "transparent"
                border.color: "#42c8ee"
                border.width: plugin.s(4)
                radius: 0
            }

            MouseArea {
                id: interaction
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                property int actionButton: Qt.NoButton
                property real pressPointerX: 0
                property real pressPointerY: 0
                property real startX: 0
                property real startY: 0
                property real startWidth: 0
                property real startHeight: 0

                cursorShape: actionButton === Qt.RightButton ? Qt.SizeFDiagCursor : Qt.OpenHandCursor

                onPressed: function(mouse) {
                    actionButton = mouse.button
                    const pointer = mapToItem(pinEntry.parent, mouse.x, mouse.y)
                    pressPointerX = pointer.x
                    pressPointerY = pointer.y
                    startX = pinEntry.x
                    startY = pinEntry.y
                    startWidth = pinEntry.width
                    startHeight = pinEntry.height
                }

                onPositionChanged: function(mouse) {
                    if (!pressed) return
                    const pointer = mapToItem(pinEntry.parent, mouse.x, mouse.y)
                    const dx = pointer.x - pressPointerX
                    const dy = pointer.y - pressPointerY
                    if (actionButton === Qt.LeftButton) {
                        pinEntry.x = Math.max(0, Math.min(root.width - pinEntry.width, startX + dx))
                        pinEntry.y = Math.max(0, Math.min(root.height - pinEntry.height, startY + dy))
                    } else if (actionButton === Qt.RightButton) {
                        const startDistance = Math.hypot(pressPointerX - startX, pressPointerY - startY)
                        const currentDistance = Math.hypot(pointer.x - startX, pointer.y - startY)
                        const minScale = Math.max(plugin.s(80) / startWidth, plugin.s(48) / startHeight)
                        const maxScale = Math.max(minScale, Math.min(
                            (root.width - startX) / startWidth,
                            (root.height - startY) / startHeight
                        ))
                        const scale = startDistance > 1
                            ? currentDistance / startDistance
                            : 1 + currentDistance / Math.max(startWidth, startHeight)
                        const clampedScale = Math.max(minScale, Math.min(maxScale, scale))
                        pinEntry.pinWidth = startWidth * clampedScale
                        pinEntry.pinHeight = startHeight * clampedScale
                    }
                }

                onReleased: function(mouse) {
                    const moved = Math.abs(pinEntry.x - startX) > plugin.s(4)
                        || Math.abs(pinEntry.y - startY) > plugin.s(4)
                    const resized = Math.abs(pinEntry.width - startWidth) > plugin.s(4)
                        || Math.abs(pinEntry.height - startHeight) > plugin.s(4)
                    if (actionButton === Qt.RightButton) {
                        if (resized)
                            root.saveGeometry(Number(pinEntry.modelData.sourceIndex), pinEntry.x, pinEntry.y, pinEntry.width, pinEntry.height)
                    } else if (moved) {
                        root.saveGeometry(Number(pinEntry.modelData.sourceIndex), pinEntry.x, pinEntry.y, pinEntry.width, pinEntry.height)
                    } else {
                        Qt.openUrlExternally(root.urlFor(pinEntry.pinPath))
                    }
                    actionButton = Qt.NoButton
                }
            }
        }
    }
}
