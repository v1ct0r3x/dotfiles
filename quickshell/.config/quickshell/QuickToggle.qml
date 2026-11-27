import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    property string icon: ""
    property string title: ""
    property string subtitle: ""
    property bool active: false

    signal toggled()
    signal openDetails()

    color: root.active 
        ? Qt.rgba(180/255, 190/255, 254/255, 0.12)
        : (cardMouse.containsMouse ? Theme.surface1 : Theme.surface0)

    radius: 14
    border.color: root.active 
        ? Theme.lavender 
        : (cardMouse.containsMouse ? Theme.borderHighlight : Theme.borderMuted)
    border.width: 1

    Behavior on color {
        ColorAnimation { duration: Theme.animFast }
    }
    Behavior on border.color {
        ColorAnimation { duration: Theme.animFast }
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 10
        spacing: 10

        // ================= ICON BADGE =================
        Rectangle {
            width: 32
            height: 32
            radius: 16
            color: root.active ? Theme.lavender : Theme.surface1

            Behavior on color {
                ColorAnimation { duration: Theme.animFast }
            }

            Text {
                anchors.centerIn: parent
                text: root.icon
                font.family: Theme.fontFamily
                font.pixelSize: 15
                color: root.active ? Theme.mantle : Theme.subtext0
            }
        }

        // ================= TEXT LABELS =================
        ColumnLayout {
            Layout.fillWidth: true
            spacing: 1

            Text {
                text: root.title
                font.family: Theme.fontFamily
                font.pixelSize: 12
                font.bold: true
                color: Theme.text
                elide: Text.ElideRight
                Layout.fillWidth: true
            }

            Text {
                text: root.subtitle
                font.family: Theme.fontFamily
                font.pixelSize: 10
                color: root.active ? Theme.lavender : Theme.subtext0
                elide: Text.ElideRight
                Layout.fillWidth: true
            }
        }

        // ================= OPEN TOOL BUTTON =================
        Rectangle {
            width: 24
            height: 24
            radius: 12
            color: moreMouse.containsMouse ? Theme.surface2 : "transparent"

            Text {
                anchors.centerIn: parent
                text: "󰅂"
                font.family: Theme.fontFamily
                font.pixelSize: 12
                color: moreMouse.containsMouse ? Theme.lavender : Theme.subtext0
            }

            MouseArea {
                id: moreMouse
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: root.openDetails()
            }
        }
    }

    MouseArea {
        id: cardMouse
        anchors.fill: parent
        anchors.rightMargin: 30 // Don't intercept more button
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        acceptedButtons: Qt.LeftButton | Qt.RightButton

        onClicked: mouse => {
            if (mouse.button === Qt.RightButton) {
                root.openDetails();
            } else {
                root.toggled();
            }
        }
    }
}
