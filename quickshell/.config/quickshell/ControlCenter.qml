import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    required property var services
    signal closeRequested()

    width: 440
    implicitHeight: {
        if (currentView === "main") {
            return mainCol.implicitHeight + 32;
        }
        return 380;
    }

radius: 20

    // Solid background for popup, as requested
    color: Theme.popupBg
    border.color: Theme.lavender
    border.width: 1

    property string currentView: "main" // "main", "wifi", "bluetooth"

    StackLayout {
        anchors.fill: parent
        anchors.margins: 16
        currentIndex: root.currentView === "main" ? 0 : (root.currentView === "wifi" ? 1 : 2)

        // ==========================================
        // PAGE 0: MAIN VIEW
        // ==========================================
        Item {
            id: mainPage

            ColumnLayout {
                id: mainCol
                anchors.fill: parent
                spacing: 12

                // ================= HEADER =================
                RowLayout {
                    Layout.fillWidth: true

                    Row {
                        spacing: 8
                        Layout.alignment: Qt.AlignVCenter

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            text: "󰃭"
                            font.family: Theme.fontFamily
                            font.pixelSize: 16
                            color: Theme.lavender
                        }

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            text: root.services.fullDate
                            font.family: Theme.fontFamily
                            font.pixelSize: 13
                            font.bold: true
                            color: Theme.text
                        }
                    }

                    Item { Layout.fillWidth: true }

                    // Close Button
                    Rectangle {
                        width: 26
                        height: 26
                        radius: 13
                        color: closeMouse.containsMouse ? Theme.surface2 : Theme.surface0
                        border.color: closeMouse.containsMouse ? Theme.borderHighlight : Theme.borderMuted
                        border.width: 1

                        Behavior on color { ColorAnimation { duration: Theme.animFast } }

                        Text {
                            anchors.centerIn: parent
                            text: "󰅖"
                            font.family: Theme.fontFamily
                            font.pixelSize: 12
                            color: closeMouse.containsMouse ? Theme.lavender : Theme.subtext0
                        }

                        MouseArea {
                            id: closeMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.closeRequested()
                        }
                    }
                }

                // ================= CALENDAR =================
                CalendarWidget {
                    id: calendar
                    Layout.fillWidth: true
                    Layout.preferredHeight: 240
                }

                // ================= QUICK TOGGLES (WIFI, BLUETOOTH) =================
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    // Wi-Fi Quick Toggle
                    QuickToggle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 50
                        icon: root.services.wifiIcon
                        title: "Wi-Fi"
                        subtitle: root.services.wifiEnabled 
                            ? (root.services.wifiSsid.length > 0 ? root.services.wifiSsid : "On")
                            : "Off"
                        active: root.services.wifiEnabled
                        onToggled: root.services.toggleWifi()
                        onOpenDetails: {
                            root.currentView = "wifi";
                            root.services.refreshWifiList();
                        }
                    }

                    // Bluetooth Quick Toggle
                    QuickToggle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 50
                        icon: root.services.bluetoothIcon
                        title: "Bluetooth"
                        subtitle: root.services.bluetoothEnabled 
                            ? (root.services.bluetoothDevice.length > 0 ? root.services.bluetoothDevice : "On")
                            : "Off"
                        active: root.services.bluetoothEnabled
                        onToggled: root.services.toggleBluetooth()
                        onOpenDetails: {
                            root.currentView = "bluetooth";
                            root.services.refreshBtList();
                        }
                    }
                }

                // ================= QUICK TOGGLES (CHARGE LIMIT & NIGHT LIGHT) =================
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    // Charge Limit 80% Toggle Card
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 50
                        radius: 14
                        color: root.services.chargeLimitEnabled
                            ? Qt.rgba(180/255, 190/255, 254/255, 0.12)
                            : (chargeLimitMouse.containsMouse ? Theme.surface1 : Theme.surface0)
                        border.color: root.services.chargeLimitEnabled ? Theme.lavender : Theme.borderMuted
                        border.width: 1

                        Behavior on color { ColorAnimation { duration: Theme.animFast } }

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 10
                            anchors.rightMargin: 10
                            spacing: 8

                            Rectangle {
                                width: 32
                                height: 32
                                radius: 16
                                color: root.services.chargeLimitEnabled ? Theme.lavender : Theme.surface1

                                Text {
                                    anchors.centerIn: parent
                                    text: "󰚥"
                                    font.family: Theme.fontFamily
                                    font.pixelSize: 15
                                    color: root.services.chargeLimitEnabled ? Theme.mantle : Theme.subtext0
                                }
                            }

                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 1

                                Text {
                                    text: "Charge Limit"
                                    font.family: Theme.fontFamily
                                    font.pixelSize: 12
                                    font.bold: true
                                    color: Theme.text
                                    elide: Text.ElideRight
                                    Layout.fillWidth: true
                                }

                                Text {
                                    text: root.services.chargeLimitEnabled ? "Active • 80%" : "Off • 100%"
                                    font.family: Theme.fontFamily
                                    font.pixelSize: 10
                                    color: root.services.chargeLimitEnabled ? Theme.lavender : Theme.subtext0
                                    elide: Text.ElideRight
                                    Layout.fillWidth: true
                                }
                            }

                            // Switch Pill
                            Rectangle {
                                width: 36
                                height: 20
                                radius: 10
                                color: root.services.chargeLimitEnabled ? Theme.lavender : Theme.surface2

                                Behavior on color { ColorAnimation { duration: Theme.animFast } }

                                Rectangle {
                                    width: 14
                                    height: 14
                                    radius: 7
                                    color: Theme.mantle
                                    anchors.verticalCenter: parent.verticalCenter
                                    x: root.services.chargeLimitEnabled ? parent.width - 17 : 3

                                    Behavior on x { NumberAnimation { duration: Theme.animFast } }
                                }
                            }
                        }

                        MouseArea {
                            id: chargeLimitMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.services.toggleChargeLimit()
                        }
                    }

                    // Night Light (hyprsunset) Toggle Card
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 50
                        radius: 14
                        color: root.services.nightLightEnabled
                            ? Qt.rgba(180/255, 190/255, 254/255, 0.12)
                            : (nightLightMouse.containsMouse ? Theme.surface1 : Theme.surface0)
                        border.color: root.services.nightLightEnabled ? Theme.lavender : Theme.borderMuted
                        border.width: 1

                        Behavior on color { ColorAnimation { duration: Theme.animFast } }

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 10
                            anchors.rightMargin: 10
                            spacing: 8

                            Rectangle {
                                width: 32
                                height: 32
                                radius: 16
                                color: root.services.nightLightEnabled ? Theme.lavender : Theme.surface1

                                Text {
                                    anchors.centerIn: parent
                                    text: root.services.nightLightEnabled ? "󰖔" : "󰖙"
                                    font.family: Theme.fontFamily
                                    font.pixelSize: 15
                                    color: root.services.nightLightEnabled ? Theme.mantle : Theme.subtext0
                                }
                            }

                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 1

                                Text {
                                    text: "Night Light"
                                    font.family: Theme.fontFamily
                                    font.pixelSize: 12
                                    font.bold: true
                                    color: Theme.text
                                    elide: Text.ElideRight
                                    Layout.fillWidth: true
                                }

                                Text {
                                    text: root.services.nightLightEnabled
                                        ? ("On • " + root.services.nightLightTemp + "K")
                                        : "Off"
                                    font.family: Theme.fontFamily
                                    font.pixelSize: 10
                                    color: root.services.nightLightEnabled ? Theme.lavender : Theme.subtext0
                                    elide: Text.ElideRight
                                    Layout.fillWidth: true
                                }
                            }

                            // Switch Pill
                            Rectangle {
                                width: 36
                                height: 20
                                radius: 10
                                color: root.services.nightLightEnabled ? Theme.lavender : Theme.surface2

                                Behavior on color { ColorAnimation { duration: Theme.animFast } }

                                Rectangle {
                                    width: 14
                                    height: 14
                                    radius: 7
                                    color: Theme.mantle
                                    anchors.verticalCenter: parent.verticalCenter
                                    x: root.services.nightLightEnabled ? parent.width - 17 : 3

                                    Behavior on x { NumberAnimation { duration: Theme.animFast } }
                                }
                            }
                        }

                        MouseArea {
                            id: nightLightMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.services.toggleNightLight()
                        }
                    }
                }

                // ================= SLIDERS (VOLUME & BRIGHTNESS) =================
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    SliderWidget {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 44
                        icon: root.services.volumeIcon
                        value: root.services.volume
                        muted: root.services.volumeMuted
                        showMoreButton: true
                        onValueChangedByUser: val => root.services.setVolume(val)
                        onIconClicked: root.services.toggleMute()
                        onMoreClicked: root.services.openAudioSettings()
                    }

                    SliderWidget {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 44
                        icon: root.services.brightnessIcon
                        value: root.services.brightness
                        muted: false
                        showMoreButton: false
                        onValueChangedByUser: val => root.services.setBrightness(val)
                        onIconClicked: {
                            let next = root.services.brightness > 50 ? 20 : 80;
                            root.services.setBrightness(next);
                        }
                    }

                    SliderWidget {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 44
                        icon: root.services.nightLightEnabled ? "󰖔" : "󰖙"
                        value: root.services.nightLightTemp
                        minValue: 2500
                        maxValue: 6500
                        stepSize: 100
                        dragStep: 50
                        unit: "K"
                        muted: !root.services.nightLightEnabled
                        showMoreButton: false
                        onValueChangedByUser: val => root.services.setNightLightTemp(val)
                        onIconClicked: root.services.toggleNightLight()
                    }
                }

                // ================= BATTERY & SYSTEM ACTIONS =================
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    // Battery Info Box
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 44
                        radius: 12
                        color: Theme.surface0
                        border.color: Theme.borderMuted
                        border.width: 1

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 12
                            anchors.rightMargin: 12
                            spacing: 8

                            Text {
                                text: root.services.batteryIcon
                                font.family: Theme.fontFamily
                                font.pixelSize: 16
                                color: root.services.batteryColor
                            }

                            Column {
                                Layout.alignment: Qt.AlignVCenter
                                spacing: 1

                                Text {
                                    text: "Battery: " + root.services.batteryLevel + "%"
                                    font.family: Theme.fontFamily
                                    font.pixelSize: 11
                                    font.bold: true
                                    color: Theme.text
                                }

                                Text {
                                    text: root.services.batteryStatus
                                    font.family: Theme.fontFamily
                                    font.pixelSize: 9
                                    color: Theme.subtext0
                                }
                            }
                        }
                    }

                    // Power Buttons Row
                    Row {
                        spacing: 6
                        Layout.alignment: Qt.AlignVCenter

                        // Lock Screen
                        Rectangle {
                            width: 36
                            height: 36
                            radius: 10
                            color: lockMouse.containsMouse ? Theme.surface2 : Theme.surface0
                            border.color: lockMouse.containsMouse ? Theme.lavender : Theme.borderMuted
                            border.width: 1

                            Text {
                                anchors.centerIn: parent
                                text: "󰌾"
                                font.family: Theme.fontFamily
                                font.pixelSize: 14
                                color: lockMouse.containsMouse ? Theme.lavender : Theme.subtext0
                            }

                            MouseArea {
                                id: lockMouse
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    root.closeRequested();
                                    root.services.lockSession();
                                }
                            }
                        }

                        // Suspend
                        Rectangle {
                            width: 36
                            height: 36
                            radius: 10
                            color: suspMouse.containsMouse ? Theme.surface2 : Theme.surface0
                            border.color: suspMouse.containsMouse ? Theme.lavender : Theme.borderMuted
                            border.width: 1

                            Text {
                                anchors.centerIn: parent
                                text: "󰤄"
                                font.family: Theme.fontFamily
                                font.pixelSize: 14
                                color: suspMouse.containsMouse ? Theme.lavender : Theme.subtext0
                            }

                            MouseArea {
                                id: suspMouse
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    root.closeRequested();
                                    root.services.suspendSession();
                                }
                            }
                        }

                        // Reboot
                        Rectangle {
                            width: 36
                            height: 36
                            radius: 10
                            color: rebMouse.containsMouse ? Theme.surface2 : Theme.surface0
                            border.color: rebMouse.containsMouse ? Theme.peach : Theme.borderMuted
                            border.width: 1

                            Text {
                                anchors.centerIn: parent
                                text: "󰑓"
                                font.family: Theme.fontFamily
                                font.pixelSize: 14
                                color: rebMouse.containsMouse ? Theme.peach : Theme.subtext0
                            }

                            MouseArea {
                                id: rebMouse
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    root.closeRequested();
                                    root.services.rebootSession();
                                }
                            }
                        }

                        // Shutdown
                        Rectangle {
                            width: 36
                            height: 36
                            radius: 10
                            color: shutMouse.containsMouse ? Theme.red : Theme.surface0
                            border.color: shutMouse.containsMouse ? Theme.red : Theme.borderMuted
                            border.width: 1

                            Text {
                                anchors.centerIn: parent
                                text: "󰐥"
                                font.family: Theme.fontFamily
                                font.pixelSize: 14
                                color: shutMouse.containsMouse ? Theme.mantle : Theme.red
                            }

                            MouseArea {
                                id: shutMouse
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    root.closeRequested();
                                    root.services.poweroffSession();
                                }
                            }
                        }
                    }
                }
            }
        }

        // ==========================================
        // PAGE 1: WI-FI VIEW
        // ==========================================
        WifiPane {
            id: wifiPage
            services: root.services
            onBackRequested: root.currentView = "main"
        }

        // ==========================================
        // PAGE 2: BLUETOOTH VIEW
        // ==========================================
        BluetoothPane {
            id: btPage
            services: root.services
            onBackRequested: root.currentView = "main"
        }
    }
}
