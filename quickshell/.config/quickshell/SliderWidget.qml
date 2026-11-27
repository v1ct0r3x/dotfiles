import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    property string icon: ""
    property int value: 50
    property int minValue: 0
    property int maxValue: 100
    property int stepSize: 5
    property int dragStep: 1
    property string unit: "%"
    property string label: ""
    property bool muted: false
    property bool showMoreButton: false

    signal valueChangedByUser(int newValue)
    signal iconClicked()
    signal moreClicked()

    color: Theme.surface0
    radius: 14
    border.color: sliderMouse.containsMouse ? Theme.borderHighlight : Theme.borderMuted
    border.width: 1

    Behavior on border.color {
        ColorAnimation { duration: Theme.animFast }
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 10
        spacing: 10

        // ================= ICON BUTTON =================
        Rectangle {
            width: 32
            height: 32
            radius: 16
            color: root.muted ? Theme.red : (iconMouse.containsMouse ? Theme.surface2 : Theme.surface1)

            Behavior on color {
                ColorAnimation { duration: Theme.animFast }
            }

            Text {
                anchors.centerIn: parent
                text: root.icon
                font.family: Theme.fontFamily
                font.pixelSize: 15
                color: root.muted ? Theme.mantle : (iconMouse.containsMouse ? Theme.lavender : Theme.text)
            }

            MouseArea {
                id: iconMouse
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: root.iconClicked()
            }
        }

        // ================= SLIDER TRACK =================
        Item {
            id: trackContainer
            Layout.fillWidth: true
            height: 24

            Rectangle {
                id: trackBg
                anchors.fill: parent
                anchors.topMargin: 7
                anchors.bottomMargin: 7
                radius: 5
                color: Theme.surface2

                // Progress Fill
                Rectangle {
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    width: {
                        let span = root.maxValue - root.minValue;
                        let ratio = span > 0 ? (root.value - root.minValue) / span : 0;
                        return Math.max(0, Math.min(parent.width, parent.width * ratio));
                    }
                    radius: 5
                    color: root.muted ? Theme.overlay0 : Theme.lavender

                    Behavior on width {
                        enabled: !sliderMouse.pressed
                        NumberAnimation { duration: Theme.animFast }
                    }
                }
            }

            MouseArea {
                id: sliderMouse
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor

                function updateFromMouse(mouseX) {
                    let span = root.maxValue - root.minValue;
                    let raw = root.minValue + (mouseX / width) * span;
                    let snapped = root.dragStep > 1
                        ? Math.round(raw / root.dragStep) * root.dragStep
                        : Math.round(raw);
                    let val = Math.max(root.minValue, Math.min(root.maxValue, snapped));
                    root.valueChangedByUser(val);
                }

                onPressed: mouse => updateFromMouse(mouse.x)
                onPositionChanged: mouse => {
                    if (pressed) updateFromMouse(mouse.x);
                }

                onWheel: wheel => {
                    let step = wheel.angleDelta.y > 0 ? root.stepSize : -root.stepSize;
                    let newVal = Math.max(root.minValue, Math.min(root.maxValue, root.value + step));
                    root.valueChangedByUser(newVal);
                }
            }
        }

        // ================= VALUE PERCENTAGE =================
        Text {
            text: root.value + root.unit
            font.family: Theme.fontFamily
            font.pixelSize: 12
            font.bold: true
            color: root.muted ? Theme.overlay0 : Theme.text
            Layout.preferredWidth: root.unit === "K" ? 46 : 38
            horizontalAlignment: Text.AlignRight
        }

        // ================= OPTIONAL MORE BUTTON =================
        Rectangle {
            visible: root.showMoreButton
            width: 26
            height: 26
            radius: 13
            color: moreMouse.containsMouse ? Theme.surface2 : "transparent"

            Text {
                anchors.centerIn: parent
                text: "󰒓"
                font.family: Theme.fontFamily
                font.pixelSize: 13
                color: moreMouse.containsMouse ? Theme.lavender : Theme.subtext0
            }

            MouseArea {
                id: moreMouse
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: root.moreClicked()
            }
        }
    }
}
