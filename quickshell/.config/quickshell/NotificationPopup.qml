import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Notifications

Rectangle {
    id: root

    required property var notification
    signal dismissed()

    implicitWidth: 360
    implicitHeight: content.implicitHeight + 28
    radius: 16
    color: Theme.popupBg
    border.color: notification.urgency === NotificationUrgency.Critical ? Theme.red : Theme.lavender
    border.width: 1

    Timer {
        interval: root.notification.expireTimeout > 0
            ? root.notification.expireTimeout * 1000
            : 5000
        running: !hoverArea.containsMouse
        repeat: false
        onTriggered: root.notification.expire()
    }

    ColumnLayout {
        id: content
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.margins: 14
        spacing: 8

        RowLayout {
            Layout.fillWidth: true
            spacing: 10

            Image {
                Layout.preferredWidth: 22
                Layout.preferredHeight: 22
                source: root.notification.image !== "" ? root.notification.image : Quickshell.iconPath(root.notification.appIcon, true)
                fillMode: Image.PreserveAspectFit
                visible: source !== ""
            }

            Text {
                Layout.fillWidth: true
                text: root.notification.appName
                elide: Text.ElideRight
                font.family: Theme.fontFamily
                font.pixelSize: 11
                font.bold: true
                color: Theme.subtext1
            }

            Text {
                text: "󰅖"
                font.family: Theme.fontFamily
                font.pixelSize: 13
                color: closeArea.containsMouse ? Theme.lavender : Theme.subtext0

                MouseArea {
                    id: closeArea
                    anchors.fill: parent
                    anchors.margins: -6
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.notification.dismiss()
                }
            }
        }

        Text {
            Layout.fillWidth: true
            text: root.notification.summary
            wrapMode: Text.Wrap
            font.family: Theme.fontFamily
            font.pixelSize: 13
            font.bold: true
            color: Theme.text
        }

        Text {
            Layout.fillWidth: true
            visible: root.notification.body !== ""
            text: root.notification.body
            textFormat: Text.StyledText
            wrapMode: Text.Wrap
            font.family: Theme.fontFamily
            font.pixelSize: 11
            color: Theme.subtext1
        }

        Row {
            Layout.fillWidth: true
            spacing: 6
            visible: root.notification.actions.length > 0

            Repeater {
                model: root.notification.actions

                Rectangle {
                    required property var modelData
                    width: Math.max(70, actionText.implicitWidth + 18)
                    height: 28
                    radius: 8
                    color: actionArea.containsMouse ? Theme.surface2 : Theme.surface1

                    Text {
                        id: actionText
                        anchors.centerIn: parent
                        text: modelData.text
                        font.family: Theme.fontFamily
                        font.pixelSize: 10
                        color: Theme.text
                    }

                    MouseArea {
                        id: actionArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: modelData.invoke()
                    }
                }
            }
        }
    }

    Connections {
        target: root.notification
        function onClosed() { root.dismissed(); }
    }

    MouseArea {
        id: hoverArea
        anchors.fill: parent
        z: -1
        hoverEnabled: true
    }
}
