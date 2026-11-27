import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.DBusMenu

Rectangle {
    id: root

    required property var parentWindow
    property var trayItem: null
    property var currentMenu: null
    property var menuStack: []

    visible: trayItem !== null && currentMenu !== null
    implicitWidth: 260
    implicitHeight: menuColumn.implicitHeight + 16
    radius: 14
    antialiasing: true
    color: Theme.popupBg
    border.color: Theme.lavender
    border.width: 2

    function open(item) {
        if (!item || !item.hasMenu || !item.menu)
            return;

        trayItem = item;
        currentMenu = item.menu;
        menuStack = [];
    }

    function close() {
        if (currentMenu && currentMenu.closed)
            currentMenu.closed();
        trayItem = null;
        currentMenu = null;
        menuStack = [];
    }

    function openSubmenu(entry) {
        if (currentMenu && currentMenu.closed)
            currentMenu.closed();
        menuStack = menuStack.concat([currentMenu]);
        currentMenu = entry;
        currentMenu.opened();
    }

    function goBack() {
        if (menuStack.length === 0) {
            close();
            return;
        }

        if (currentMenu && currentMenu.closed)
            currentMenu.closed();
        currentMenu = menuStack[menuStack.length - 1];
        menuStack = menuStack.slice(0, -1);
        if (currentMenu && currentMenu.opened)
            currentMenu.opened();
    }

    QsMenuOpener {
        id: menuOpener
        menu: root.currentMenu
    }

    Keys.onEscapePressed: root.close()

    ColumnLayout {
        id: menuColumn
        anchors.fill: parent
        anchors.margins: 8
        spacing: 2

        RowLayout {
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            visible: root.menuStack.length > 0

            Rectangle {
                Layout.preferredWidth: 30
                Layout.preferredHeight: 30
                radius: 8
                color: backArea.containsMouse ? Theme.surface1 : "transparent"

                Text {
                    anchors.centerIn: parent
                    text: "󰁍"
                    font.family: Theme.fontFamily
                    font.pixelSize: 14
                    color: Theme.lavender
                }

                MouseArea {
                    id: backArea
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.goBack()
                }
            }

            Text {
                Layout.fillWidth: true
                text: root.trayItem ? root.trayItem.title : "Menu"
                elide: Text.ElideRight
                font.family: Theme.fontFamily
                font.pixelSize: 11
                font.bold: true
                color: Theme.subtext1
            }
        }

        Repeater {
            model: menuOpener.children

            delegate: Item {
                required property var modelData
                Layout.fillWidth: true
                implicitHeight: modelData.isSeparator ? 9 : 34

                Rectangle {
                    anchors.centerIn: parent
                    width: parent.width - (modelData.isSeparator ? 10 : 0)
                    height: modelData.isSeparator ? 1 : parent.height
                    radius: 8
                    color: modelData.isSeparator
                        ? Theme.surface2
                        : (entryArea.containsMouse && modelData.enabled ? Theme.surface1 : "transparent")

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 8
                        anchors.rightMargin: 8
                        spacing: 8
                        visible: !modelData.isSeparator

                        Image {
                            Layout.preferredWidth: 16
                            Layout.preferredHeight: 16
                            source: modelData.icon
                            sourceSize.width: width
                            sourceSize.height: height
                            fillMode: Image.PreserveAspectFit
                            visible: modelData.icon !== ""
                        }

                        Text {
                            Layout.preferredWidth: modelData.icon !== "" ? 0 : 16
                            text: modelData.buttonType !== QsMenuButtonType.None
                                ? (modelData.checkState === Qt.Checked ? "󰄬" : "󰄱")
                                : ""
                            font.family: Theme.fontFamily
                            font.pixelSize: 14
                            color: Theme.lavender
                        }

                        Text {
                            Layout.fillWidth: true
                            text: modelData.text
                            elide: Text.ElideRight
                            font.family: Theme.fontFamily
                            font.pixelSize: 12
                            color: modelData.enabled ? Theme.text : Theme.overlay0
                        }

                        Text {
                            text: modelData.hasChildren ? "󰅂" : ""
                            font.family: Theme.fontFamily
                            font.pixelSize: 13
                            color: Theme.lavender
                        }
                    }

                    MouseArea {
                        id: entryArea
                        anchors.fill: parent
                        enabled: !modelData.isSeparator && modelData.enabled
                        hoverEnabled: true
                        cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
                        onClicked: {
                            if (modelData.hasChildren) {
                                root.openSubmenu(modelData);
                            } else {
                                modelData.triggered();
                                root.close();
                            }
                        }
                    }
                }
            }
        }
    }
}
