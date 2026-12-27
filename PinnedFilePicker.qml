import QtQuick
import QtQuick.Controls as Controls
import QtQuick.Layouts
import Qt.labs.folderlistmodel
import Quickshell
import qs.sdk
Controls.Popup {
    id: picker
    property var plugin: null
    property url currentFolder: "file://" + (Quickshell.env("HOME") || "/")
    property url selectedFile: ""
    property real unitSize: plugin ? plugin.s(1) : 1
    signal fileSelected(string path)
    parent: Overlay.overlay
    x: parent ? Math.max(0, (parent.width - width) / 2) : 0
    y: parent ? Math.max(0, (parent.height - height) / 2) : 0
    width: parent ? Math.min(parent.width - scale * 32, scale * 760) : scale * 760
    height: parent ? Math.min(parent.height - scale * 32, scale * 620) : scale * 620
    padding: scale * 14
    modal: true
    dim: true
    closePolicy: Controls.Popup.CloseOnEscape
    function setFolder(path) {
        let value = String(path);
        if (!value.startsWith("file://")) value = "file://" + encodeURI(value);
        currentFolder = value;
        selectedFile = "";
    }
    function goUp() {
        let path = decodeURIComponent(String(currentFolder).replace(/^file:\/\//, ""));
        while (path.length > 1 && path.endsWith("/")) path = path.slice(0, -1);
        const slash = path.lastIndexOf("/");
        setFolder(slash <= 0 ? "/" : path.slice(0, slash));
    }
    function localPath(url) {
        return decodeURIComponent(String(url).replace(/^file:\/\//, ""));
    }
    background: Rectangle {
        radius: ThemeBackend.borderRadius
        color: ThemeBackend.base
        border.width: 1
        border.color: ThemeBackend.surface2
    }
    FolderListModel {
        id: files
        folder: picker.currentFolder
        showDirs: true
        showFiles: true
        showDotAndDotDot: false
        sortField: FolderListModel.Name
        sortReversed: false
    }
    contentItem: ColumnLayout {
        spacing: picker.unitSize * 10
        RowLayout {
            Layout.fillWidth: true
            Text {
                Layout.fillWidth: true
                text: "Selecciona un archivo"
                color: ThemeBackend.text
                font.family: ThemeBackend.fontFamily
                font.pixelSize: picker.unitSize * 18
                font.bold: true
                elide: Text.ElideRight
            }
            PluginButton {
                text: "Cerrar"
                onClicked: picker.close()
            }
        }
        RowLayout {
            Layout.fillWidth: true
            PluginButton {
                text: "Inicio"
                onClicked: picker.setFolder(Quickshell.env("HOME") || "/")
            }
            PluginButton {
                text: "Descargas"
                onClicked: picker.setFolder((Quickshell.env("HOME") || "/") + "/Downloads")
            }
            PluginButton {
                text: "Subir carpeta"
                onClicked: picker.goUp()
            }
            Text {
                Layout.fillWidth: true
                text: picker.localPath(picker.currentFolder)
                color: ThemeBackend.subtext0
                font.family: ThemeBackend.fontFamily
                font.pixelSize: picker.unitSize * 11
                elide: Text.ElideMiddle
                horizontalAlignment: Text.AlignRight
            }
        }
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: ThemeBackend.borderRadius
            color: ThemeBackend.mantle
            clip: true
            ListView {
                id: fileList
                anchors.fill: parent
                anchors.margins: picker.unitSize * 6
                spacing: picker.unitSize * 3
                model: files
                clip: true
                delegate: Rectangle {
                    required property int index
                    required property string fileName
                    required property url fileURL
                    required property bool fileIsDir
                    width: fileList.width
                    height: picker.unitSize * 38
                    radius: ThemeBackend.borderRadius
                    color: picker.selectedFile === fileURL ? ThemeBackend.surface1 : "transparent"
                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: picker.unitSize * 10
                        anchors.rightMargin: picker.unitSize * 10
                        spacing: picker.unitSize * 8
                        Text {
                            text: fileIsDir ? "󰉋" : "󰈔"
                            color: fileIsDir ? ThemeBackend.blue : ThemeBackend.subtext0
                            font.pixelSize: picker.unitSize * 15
                        }
                        Text {
                            Layout.fillWidth: true
                            text: fileName
                            color: ThemeBackend.text
                            font.family: ThemeBackend.fontFamily
                            font.pixelSize: picker.unitSize * 12
                            elide: Text.ElideMiddle
                        }
                        Text {
                            visible: picker.selectedFile === fileURL
                            text: "Seleccionado"
                            color: ThemeBackend.blue
                            font.family: ThemeBackend.fontFamily
                            font.pixelSize: picker.unitSize * 10
                        }
                    }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            if (fileIsDir) picker.setFolder(fileURL);
                            else picker.selectedFile = fileURL;
                        }
                        onDoubleClicked: {
                            if (fileIsDir) picker.setFolder(fileURL);
                            else {
                                picker.selectedFile = fileURL;
                                picker.fileSelected(picker.localPath(fileURL));
                                picker.close();
                            }
                        }
                    }
                }
                Text {
                    anchors.centerIn: parent
                    visible: files.count === 0
                    text: "Esta carpeta está vacía"
                    color: ThemeBackend.subtext0
                    font.family: ThemeBackend.fontFamily
                    font.pixelSize: picker.unitSize * 12
                }
            }
        }
        RowLayout {
            Layout.fillWidth: true
            Text {
                Layout.fillWidth: true
                text: picker.selectedFile !== "" ? picker.localPath(picker.selectedFile) : "Selecciona un archivo"
                color: ThemeBackend.subtext0
                font.family: ThemeBackend.fontFamily
                font.pixelSize: picker.unitSize * 10
                elide: Text.ElideMiddle
            }
            PluginButton {
                text: "Elegir archivo"
                enabled: picker.selectedFile !== ""
                onClicked: {
                    picker.fileSelected(picker.localPath(picker.selectedFile));
                    picker.close();
                }
            }
        }
    }
}
