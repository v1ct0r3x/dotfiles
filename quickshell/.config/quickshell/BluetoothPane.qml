import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    required property var services
    signal backRequested()

    color: "transparent"

    Component.onCompleted: {
        root.services.refreshBtList();
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 12

        // ================= HEADER =================
        RowLayout {
            Layout.fillWidth: true

            // Back Button
            Rectangle {
                width: 28
                height: 28
                radius: 14
                color: backMouse.containsMouse ? Theme.surface2 : Theme.surface1

                Text {
                    anchors.centerIn: parent
                    text: "󰁍"
                    font.family: Theme.fontFamily
                    font.pixelSize: 14
                    color: Theme.lavender
                }

                MouseArea {
                    id: backMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.backRequested()
                }
            }

            Text {
                text: "Bluetooth Devices"
                font.family: Theme.fontFamily
                font.pixelSize: 14
                font.bold: true
                color: Theme.text
                Layout.fillWidth: true
            }

            // Rescan Button
            Rectangle {
                width: 28
                height: 28
                radius: 14
                color: rescanMouse.containsMouse ? Theme.surface2 : Theme.surface1

                Text {
                    anchors.centerIn: parent
                    text: "󰑐"
                    font.family: Theme.fontFamily
                    font.pixelSize: 13
                    color: Theme.lavender
                }

                MouseArea {
                    id: rescanMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.services.refreshBtList()
                }
            }

            // Power Toggle Switch
            Rectangle {
                width: 44
                height: 24
                radius: 12
                color: root.services.bluetoothEnabled ? Theme.lavender : Theme.surface2

                Behavior on color { ColorAnimation { duration: Theme.animFast } }

                Rectangle {
                    width: 18
                    height: 18
                    radius: 9
                    color: Theme.mantle
                    anchors.verticalCenter: parent.verticalCenter
                    x: root.services.bluetoothEnabled ? parent.width - 21 : 3

                    Behavior on x { NumberAnimation { duration: Theme.animFast } }
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.services.toggleBluetooth()
                }
            }
        }

        // ================= DEVICES LIST =================
        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 6
            model: root.services.bluetoothDevices

            delegate: Rectangle {
                width: ListView.view.width
                height: 44
                radius: 12
                color: modelData.connected 
                    ? Qt.rgba(180/255, 190/255, 254/255, 0.15) 
                    : (itemMouse.containsMouse ? Theme.surface1 : Theme.surface0)
                border.color: modelData.connected ? Theme.lavender : Theme.borderMuted
                border.width: 1

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 12
                    anchors.rightMargin: 12
                    spacing: 10

                    // Device Icon
                    Text {
                        text: {
                            let name = modelData.name.toLowerCase();
                            if (name.includes("head") || name.includes("p9") || name.includes("tws") || name.includes("airpod") || name.includes("ear")) {
                                return "󰋋";
                            }
                            if (name.includes("mouse")) return "󰍽";
                            if (name.includes("key")) return "󰌌";
                            return "󰂯";
                        }
                        font.family: Theme.fontFamily
                        font.pixelSize: 16
                        color: modelData.connected ? Theme.lavender : Theme.text
                    }

                    // Device Name & MAC
                    Column {
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignVCenter
                        spacing: 1

                        Text {
                            text: modelData.name
                            font.family: Theme.fontFamily
                            font.pixelSize: 12
                            font.bold: modelData.connected
                            color: Theme.text
                            elide: Text.ElideRight
                        }

                        Text {
                            text: modelData.connected ? "Connected" : modelData.mac
                            font.family: Theme.fontFamily
                            font.pixelSize: 10
                            color: modelData.connected ? Theme.lavender : Theme.subtext0
                        }
                    }

                    // Action Button (Disconnect or Connect)
                    Rectangle {
                        width: modelData.connected ? 74 : 64
                        height: 26
                        radius: 13
                        color: modelData.connected 
                            ? Theme.surface2 
                            : (btnMouse.containsMouse ? Theme.lavender : Theme.surface1)

                        Text {
                            anchors.centerIn: parent
                            text: modelData.connected ? "Disconnect" : "Connect"
                            font.family: Theme.fontFamily
                            font.pixelSize: 10
                            font.bold: true
                            color: modelData.connected ? Theme.red : (btnMouse.containsMouse ? Theme.mantle : Theme.text)
                        }

                        MouseArea {
                            id: btnMouse
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                if (modelData.connected) {
                                    root.services.disconnectBt(modelData.mac);
                                } else {
                                    root.services.connectBt(modelData.mac);
                                }
                            }
                        }
                    }
                }

                MouseArea {
                    id: itemMouse
                    anchors.fill: parent
                    anchors.rightMargin: 80
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        if (modelData.connected) {
                            root.services.disconnectBt(modelData.mac);
                        } else {
                            root.services.connectBt(modelData.mac);
                        }
                    }
                }
            }
        }
    }
}
