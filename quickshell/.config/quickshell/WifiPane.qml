import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    required property var services
    signal backRequested()

    color: "transparent"

    property string selectedSsid: ""
    property bool passwordPromptVisible: false
    property string enteredPassword: ""

    function handleNetworkSelect(net) {
        if (net.active) {
            root.services.disconnectWifi();
            return;
        }
        if (net.saved || !net.security || net.security.length === 0) {
            root.passwordPromptVisible = false;
            root.services.connectWifi(net.ssid, null);
        } else {
            root.selectedSsid = net.ssid;
            root.passwordPromptVisible = true;
            root.enteredPassword = "";
            Qt.callLater(() => pwdInput.forceActiveFocus());
        }
    }

    Connections {
        target: root.services
        function onWifiConnectFailed(ssid, error) {
            if (!ssid) return;
            root.selectedSsid = ssid;
            root.passwordPromptVisible = true;
            root.enteredPassword = "";
            Qt.callLater(() => pwdInput.forceActiveFocus());
        }
    }

    Component.onCompleted: {
        root.services.refreshWifiList();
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
                text: "Wi-Fi Networks"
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
                    onClicked: root.services.refreshWifiList()
                }
            }

            // Power Toggle Switch
            Rectangle {
                width: 44
                height: 24
                radius: 12
                color: root.services.wifiEnabled ? Theme.lavender : Theme.surface2

                Behavior on color { ColorAnimation { duration: Theme.animFast } }

                Rectangle {
                    width: 18
                    height: 18
                    radius: 9
                    color: Theme.mantle
                    anchors.verticalCenter: parent.verticalCenter
                    x: root.services.wifiEnabled ? parent.width - 21 : 3

                    Behavior on x { NumberAnimation { duration: Theme.animFast } }
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.services.toggleWifi()
                }
            }
        }

        // ================= PASSWORD PROMPT =================
        Rectangle {
            visible: root.passwordPromptVisible
            Layout.fillWidth: true
            Layout.preferredHeight: 80
            color: Theme.surface1
            radius: 12
            border.color: Theme.lavender
            border.width: 1

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 6

                Text {
                    text: "Password for \"" + root.selectedSsid + "\":"
                    font.family: Theme.fontFamily
                    font.pixelSize: 11
                    color: Theme.subtext1
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 30
                        radius: 8
                        color: Theme.surface0
                        border.color: pwdInput.activeFocus ? Theme.lavender : Theme.borderMuted
                        border.width: 1

                        TextInput {
                            id: pwdInput
                            anchors.fill: parent
                            anchors.leftMargin: 8
                            anchors.rightMargin: 8
                            verticalAlignment: TextInput.AlignVCenter
                            echoMode: TextInput.Password
                            font.family: Theme.fontFamily
                            font.pixelSize: 11
                            color: Theme.text
                            text: root.enteredPassword
                            onTextChanged: root.enteredPassword = text
                            onAccepted: connectBtnMouse.clicked(null)
                        }
                    }

                    Rectangle {
                        width: 64
                        height: 30
                        radius: 8
                        color: Theme.lavender

                        Text {
                            anchors.centerIn: parent
                            text: "Connect"
                            font.family: Theme.fontFamily
                            font.pixelSize: 11
                            font.bold: true
                            color: Theme.mantle
                        }

                        MouseArea {
                            id: connectBtnMouse
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                root.services.connectWifi(root.selectedSsid, root.enteredPassword);
                                root.passwordPromptVisible = false;
                                root.enteredPassword = "";
                            }
                        }
                    }

                    Rectangle {
                        width: 54
                        height: 30
                        radius: 8
                        color: Theme.surface2

                        Text {
                            anchors.centerIn: parent
                            text: "Cancel"
                            font.family: Theme.fontFamily
                            font.pixelSize: 11
                            color: Theme.text
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                root.passwordPromptVisible = false;
                                root.enteredPassword = "";
                            }
                        }
                    }
                }
            }
        }

        // ================= NETWORKS LIST =================
        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 6
            model: root.services.wifiNetworks

            delegate: Rectangle {
                width: ListView.view.width
                height: 44
                radius: 12
                color: modelData.active 
                    ? Qt.rgba(180/255, 190/255, 254/255, 0.15) 
                    : (itemMouse.containsMouse ? Theme.surface1 : Theme.surface0)
                border.color: modelData.active ? Theme.lavender : Theme.borderMuted
                border.width: 1

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 12
                    anchors.rightMargin: 12
                    spacing: 10

                    // Signal Icon
                    Text {
                        text: {
                            let s = modelData.signal;
                            if (s > 75) return "󰤨";
                            if (s > 50) return "󰤥";
                            if (s > 25) return "󰤢";
                            return "󰤟";
                        }
                        font.family: Theme.fontFamily
                        font.pixelSize: 16
                        color: modelData.active ? Theme.lavender : Theme.text
                    }

                    // SSID & Info
                    Column {
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignVCenter
                        spacing: 1

                        Row {
                            spacing: 6
                            Text {
                                text: modelData.ssid
                                font.family: Theme.fontFamily
                                font.pixelSize: 12
                                font.bold: modelData.active
                                color: Theme.text
                                elide: Text.ElideRight
                            }
                            Text {
                                visible: modelData.security && modelData.security.length > 0
                                text: "󰌾"
                                font.family: Theme.fontFamily
                                font.pixelSize: 10
                                color: Theme.overlay0
                            }
                        }

                        Text {
                            text: modelData.active
                                ? "Connected"
                                : (modelData.saved
                                    ? ("Saved • " + modelData.signal + "%")
                                    : (modelData.signal + "% signal"))
                            font.family: Theme.fontFamily
                            font.pixelSize: 10
                            color: modelData.active ? Theme.lavender : Theme.subtext0
                        }
                    }

                    // Action Button (Disconnect or Connect)
                    Rectangle {
                        width: modelData.active ? 74 : 64
                        height: 26
                        radius: 13
                        color: modelData.active 
                            ? Theme.surface2 
                            : (btnMouse.containsMouse ? Theme.lavender : Theme.surface1)

                        Text {
                            anchors.centerIn: parent
                            text: modelData.active ? "Disconnect" : "Connect"
                            font.family: Theme.fontFamily
                            font.pixelSize: 10
                            font.bold: true
                            color: modelData.active ? Theme.red : (btnMouse.containsMouse ? Theme.mantle : Theme.text)
                        }

                        MouseArea {
                            id: btnMouse
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.handleNetworkSelect(modelData)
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
                        if (!modelData.active) {
                            root.handleNetworkSelect(modelData);
                        }
                    }
                }
            }
        }
    }
}
