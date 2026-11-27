import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    color: Theme.surface0
    radius: 16
    border.color: Theme.borderMuted
    border.width: 1

    property var viewDate: new Date()
    property var today: new Date()

    function prevMonth() {
        root.viewDate = new Date(root.viewDate.getFullYear(), root.viewDate.getMonth() - 1, 1);
        updateDays();
    }

    function nextMonth() {
        root.viewDate = new Date(root.viewDate.getFullYear(), root.viewDate.getMonth() + 1, 1);
        updateDays();
    }

    function resetToday() {
        root.viewDate = new Date();
        updateDays();
    }

    property var daysList: []

    function updateDays() {
        let yr = root.viewDate.getFullYear();
        let mo = root.viewDate.getMonth();

        let firstDayIndex = (new Date(yr, mo, 1).getDay() + 6) % 7; // Monday = 0
        let daysInCurrentMo = new Date(yr, mo + 1, 0).getDate();
        let daysInPrevMo = new Date(yr, mo, 0).getDate();

        let list = [];
        let tYr = root.today.getFullYear();
        let tMo = root.today.getMonth();
        let tDay = root.today.getDate();

        for (let i = 0; i < 42; i++) {
            let dayNum = 0;
            let isCurrent = false;
            let isToday = false;

            if (i < firstDayIndex) {
                dayNum = daysInPrevMo - firstDayIndex + i + 1;
                isCurrent = false;
            } else if (i < firstDayIndex + daysInCurrentMo) {
                dayNum = i - firstDayIndex + 1;
                isCurrent = true;
                if (yr === tYr && mo === tMo && dayNum === tDay) {
                    isToday = true;
                }
            } else {
                dayNum = i - (firstDayIndex + daysInCurrentMo) + 1;
                isCurrent = false;
            }

            list.push({
                day: dayNum,
                isCurrent: isCurrent,
                isToday: isToday
            });
        }
        root.daysList = list;
    }

    Component.onCompleted: updateDays()

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 14
        spacing: 10

        // ================= HEADER =================
        RowLayout {
            Layout.fillWidth: true

            Text {
                readonly property var monthNames: [
                    "January", "February", "March", "April", "May", "June",
                    "July", "August", "September", "October", "November", "December"
                ]
                text: monthNames[root.viewDate.getMonth()] + " " + root.viewDate.getFullYear()
                color: Theme.lavender
                font.family: Theme.fontFamily
                font.pixelSize: 14
                font.bold: true
                Layout.fillWidth: true
            }

            // Month Navigation Buttons
            Row {
                spacing: 4

                // Prev Month Button
                Rectangle {
                    width: 26
                    height: 26
                    radius: 13
                    color: prevMouse.containsMouse ? Theme.surface1 : "transparent"
                    border.color: prevMouse.containsMouse ? Theme.borderHighlight : "transparent"
                    border.width: 1

                    Text {
                        anchors.centerIn: parent
                        text: "󰅁"
                        font.family: Theme.fontFamily
                        color: prevMouse.containsMouse ? Theme.lavender : Theme.subtext0
                        font.pixelSize: 13
                    }

                    MouseArea {
                        id: prevMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.prevMonth()
                    }
                }

                // Reset to Today Button
                Rectangle {
                    width: 48
                    height: 26
                    radius: 13
                    color: todayMouse.containsMouse ? Theme.lavender : Theme.surface1
                    
                    Text {
                        anchors.centerIn: parent
                        text: "Today"
                        font.family: Theme.fontFamily
                        font.pixelSize: 10
                        font.bold: true
                        color: todayMouse.containsMouse ? Theme.mantle : Theme.subtext1
                    }

                    MouseArea {
                        id: todayMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.resetToday()
                    }
                }

                // Next Month Button
                Rectangle {
                    width: 26
                    height: 26
                    radius: 13
                    color: nextMouse.containsMouse ? Theme.surface1 : "transparent"
                    border.color: nextMouse.containsMouse ? Theme.borderHighlight : "transparent"
                    border.width: 1

                    Text {
                        anchors.centerIn: parent
                        text: "󰅂"
                        font.family: Theme.fontFamily
                        color: nextMouse.containsMouse ? Theme.lavender : Theme.subtext0
                        font.pixelSize: 13
                    }

                    MouseArea {
                        id: nextMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.nextMonth()
                    }
                }
            }
        }

        // ================= WEEKDAY HEADER =================
        Row {
            Layout.fillWidth: true
            spacing: 0

            Repeater {
                model: ["Mo", "Tu", "We", "Th", "Fr", "Sa", "Su"]
                Item {
                    width: (root.width - 28) / 7
                    height: 20

                    Text {
                        anchors.centerIn: parent
                        text: modelData
                        color: (modelData === "Sa" || modelData === "Su") ? Theme.mauve : Theme.subtext0
                        font.family: Theme.fontFamily
                        font.pixelSize: 11
                        font.bold: true
                    }
                }
            }
        }

        // ================= DAYS GRID =================
        Grid {
            Layout.fillWidth: true
            columns: 7
            spacing: 0

            Repeater {
                model: root.daysList

                Item {
                    width: (root.width - 28) / 7
                    height: 26

                    Rectangle {
                        anchors.centerIn: parent
                        width: 24
                        height: 24
                        radius: 12
                        color: modelData.isToday 
                            ? Theme.lavender 
                            : (cellMouse.containsMouse ? Theme.surface1 : "transparent")
                        
                        Text {
                            anchors.centerIn: parent
                            text: modelData.day
                            font.family: Theme.fontFamily
                            font.pixelSize: 11
                            font.bold: modelData.isToday
                            color: modelData.isToday
                                ? Theme.mantle
                                : (modelData.isCurrent ? Theme.text : Theme.overlay0)
                        }
                    }

                    MouseArea {
                        id: cellMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                    }
                }
            }
        }
    }
}
