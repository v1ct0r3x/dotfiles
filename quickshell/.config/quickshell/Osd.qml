import QtQuick

Rectangle {
    id: root

    property string icon: "󰕾"
    property string label: "Volume"
    property int value: 50

    visible: false
    implicitWidth: 300
    implicitHeight: 72
    radius: 16
    color: Theme.popupBg
    border.color: Theme.lavender
    border.width: 2

    function show(newIcon, newLabel, newValue) {
        icon = newIcon;
        label = newLabel;
        value = Math.max(0, Math.min(100, newValue));
        visible = true;
        hideTimer.restart();
    }

    Timer {
        id: hideTimer
        interval: 1800
        repeat: false
        onTriggered: root.visible = false
    }

    Row {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        Text {
            height: parent.height
            verticalAlignment: Text.AlignVCenter
            text: root.icon
            font.family: Theme.fontFamily
            font.pixelSize: 22
            color: Theme.lavender
        }

        Column {
            width: parent.width - 50
            y: (parent.height - height) / 2
            spacing: 7

            Item {
                width: parent.width
                height: Math.max(osdLabel.implicitHeight, osdValue.implicitHeight)

                Text {
                    id: osdLabel
                    text: root.label
                    font.family: Theme.fontFamily
                    font.pixelSize: 12
                    font.bold: true
                    color: Theme.text
                }

                Text {
                    id: osdValue
                    anchors.right: parent.right
                    text: root.value + "%"
                    font.family: Theme.fontFamily
                    font.pixelSize: 12
                    font.bold: true
                    color: Theme.lavender
                }
            }

            Rectangle {
                width: parent.width
                height: 8
                radius: 4
                color: Theme.surface1

                Rectangle {
                    width: parent.width * root.value / 100
                    height: parent.height
                    radius: parent.radius
                    color: Theme.lavender
                }
            }
        }
    }
}
