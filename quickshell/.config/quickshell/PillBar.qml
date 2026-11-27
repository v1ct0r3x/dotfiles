import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.SystemTray

Rectangle {
    id: root

    required property var services
    required property var parentWindow
    property bool expanded: false
    signal clicked()
    signal trayMenuRequested(var trayItem)

    implicitHeight: 32
    implicitWidth: contentRow.implicitWidth + 24
    radius: 16

    // Translucent background for the bar
    color: pillMouse.containsMouse ? Theme.barBgHover : Theme.barBg

    border.color: root.expanded 
        ? Theme.lavender 
        : (pillMouse.containsMouse ? Theme.borderHighlight : Theme.barBorder)
    border.width: 1

    MouseArea {
        id: pillMouse
        anchors.fill: parent
        z: -1
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }

    Behavior on border.color {
        ColorAnimation { duration: Theme.animFast }
    }
    Behavior on color {
        ColorAnimation { duration: Theme.animFast }
    }

    RowLayout {
        id: contentRow
        anchors.centerIn: parent
        spacing: 9

        // ================= DATE & TIME (User format: 23:44) =================
        Row {
            spacing: 5
            Layout.alignment: Qt.AlignVCenter

            Text {
                anchors.verticalCenter: parent.verticalCenter
                text: "󰸗"
                font.family: Theme.fontFamily
                font.pixelSize: 13
                color: Theme.lavender
            }

            Text {
                anchors.verticalCenter: parent.verticalCenter
                text: root.services.clockTime
                font.family: Theme.fontFamily
                font.pixelSize: 12
                font.bold: true
                color: Theme.text
            }
        }

        // ================= SYSTEM TRAY FOR OPEN APPS =================
        Row {
            id: trayRow
            spacing: 6
            Layout.alignment: Qt.AlignVCenter
            visible: SystemTray.items.values.length > 0

            // Separator before tray
            Text {
                anchors.verticalCenter: parent.verticalCenter
                text: "•"
                font.family: Theme.fontFamily
                font.pixelSize: 10
                color: Theme.overlay0
            }

            Repeater {
                model: SystemTray.items.values

                Rectangle {
                    width: 20
                    height: 20
                    radius: 10
                    color: trayMouse.containsMouse ? Theme.surface1 : "transparent"

                    Image {
                        anchors.centerIn: parent
                        width: 15
                        height: 15
                        source: modelData.icon
                        sourceSize.width: width
                        sourceSize.height: height
                        fillMode: Image.PreserveAspectFit
                    }

                    MouseArea {
                        id: trayMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton

                        onClicked: mouse => {
                            if (mouse.button === Qt.MiddleButton) {
                                modelData.secondaryActivate();
                            } else if (mouse.button === Qt.RightButton || modelData.onlyMenu) {
                                root.trayMenuRequested(modelData);
                            } else {
                                modelData.activate();
                            }
                        }
                    }
                }
            }
        }

        // ================= SEPARATOR DOT =================
        Text {
            text: "•"
            font.family: Theme.fontFamily
            font.pixelSize: 10
            color: Theme.overlay0
            Layout.alignment: Qt.AlignVCenter
        }

        // ================= BATTERY =================
        Row {
            spacing: 5
            Layout.alignment: Qt.AlignVCenter

            Text {
                anchors.verticalCenter: parent.verticalCenter
                text: root.services.batteryIcon
                font.family: Theme.fontFamily
                font.pixelSize: 14
                color: root.services.batteryColor
            }

            Text {
                anchors.verticalCenter: parent.verticalCenter
                text: root.services.batteryLevel + "%"
                font.family: Theme.fontFamily
                font.pixelSize: 12
                font.bold: true
                color: Theme.text
            }


        }
    }

}
