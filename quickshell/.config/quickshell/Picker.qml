import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

// A small, edge-anchored window. The calculated margins put it in the middle
// of the active screen without making a full-screen surface that would prevent
// HyprlandFocusGrab from seeing clicks outside the picker.
PanelWindow {
    id: root

    property bool opened: false
    property string mode: "apps"
    property string searchText: ""
    property int selectedIndex: -1
    property var results: []

    anchors {
        top: true
        left: true
    }
    margins {
        top: Math.max(24, Math.round(((root.screen ? root.screen.height : root.implicitHeight) - root.implicitHeight) / 2))
        left: Math.max(0, Math.round(((root.screen ? root.screen.width : root.implicitWidth) - root.implicitWidth) / 2))
    }
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: opened ? WlrKeyboardFocus.OnDemand : WlrKeyboardFocus.None
    implicitWidth: 760
    implicitHeight: 590
    visible: opened
    color: "transparent"
    mask: Region { item: pickerCard }

    function fuzzyScore(haystack, needle) {
        if (needle.length === 0)
            return 0;

        let score = 0;
        let from = 0;
        for (let i = 0; i < needle.length; ++i) {
            const found = haystack.indexOf(needle[i], from);
            if (found === -1)
                return -1;
            score += found - from;
            from = found + 1;
        }
        return score;
    }

    function refreshResults() {
        const query = searchText.trim().toLowerCase();
        const matched = [];

        if (mode === "apps") {
            const applications = DesktopEntries.applications.values;
            for (let i = 0; i < applications.length; ++i) {
                const entry = applications[i];
                if (!entry || entry.noDisplay)
                    continue;

                const searchable = (entry.name + " " + entry.genericName + " " + entry.keywords.join(" ")).toLowerCase();
                const score = fuzzyScore(searchable, query);
                if (score !== -1)
                    matched.push({ kind: "app", entry: entry, score: score });
            }
        } else {
            for (let i = 0; i < clipboardEntries.length; ++i) {
                const item = clipboardEntries[i];
                const score = fuzzyScore(item.preview.toLowerCase(), query);
                if (score !== -1)
                    matched.push({ kind: "clipboard", id: item.id, preview: item.preview, image: item.image, score: score });
            }
        }

        matched.sort((left, right) => left.score - right.score);
        results = matched;
        selectedIndex = results.length > 0 ? 0 : -1;
        Qt.callLater(() => resultList.positionViewAtBeginning());
    }

    function setClipboardEntries(text) {
        const parsed = [];
        const lines = text.split("\n");
        for (let i = 0; i < lines.length; ++i) {
            const line = lines[i].replace(/\r$/, "");
            if (line.length === 0)
                continue;

            const separator = line.indexOf("\t");
            if (separator === -1)
                continue;

            const preview = line.slice(separator + 1);
            parsed.push({
                id: line.slice(0, separator),
                preview: preview,
                image: /^\[\[ binary data/i.test(preview)
            });
        }
        clipboardEntries = parsed;
        if (mode === "clipboard")
            refreshResults();
    }

    function refreshClipboard() {
        if (!clipboardList.running)
            clipboardList.running = true;
    }

    function open(newMode) {
        mode = newMode;
        searchText = "";
        opened = true;
        if (mode === "clipboard")
            refreshClipboard();
        refreshResults();
        Qt.callLater(() => searchInput.forceActiveFocus());
    }

    function close() {
        opened = false;
        searchInput.text = "";
    }

    function toggle(newMode) {
        if (opened && mode === newMode)
            close();
        else
            open(newMode);
    }

    function moveSelection(offset) {
        if (results.length === 0)
            return;
        selectedIndex = (selectedIndex + offset + results.length) % results.length;
        resultList.positionViewAtIndex(selectedIndex, ListView.Contain);
    }

    function activate(index) {
        if (index < 0 || index >= results.length)
            return;

        const item = results[index];
        if (item.kind === "app") {
            if (item.entry.runInTerminal && item.entry.command && item.entry.command.length > 0) {
                let args = ["rio"];
                if (item.entry.workingDirectory && item.entry.workingDirectory.length > 0) {
                    args.push("-w", item.entry.workingDirectory);
                }
                args.push("-e");
                for (let i = 0; i < item.entry.command.length; ++i) {
                    args.push(item.entry.command[i]);
                }
                Quickshell.execDetached(args);
            } else {
                item.entry.execute();
            }
        } else {
            clipboardCopy.command = ["sh", "-c", "cliphist decode \"$1\" | wl-copy", "picker-copy", item.id];
            clipboardCopy.running = true;
        }
        close();
    }

    function deleteSelected() {
        if (mode !== "clipboard" || selectedIndex < 0 || selectedIndex >= results.length)
            return;
        clipboardDelete.command = ["cliphist", "delete", results[selectedIndex].id];
        clipboardDelete.running = true;
    }

    function clearClipboard() {
        clipboardClear.running = true;
    }

    property var clipboardEntries: []

    Connections {
        target: DesktopEntries

        function onApplicationsChanged() {
            if (root.opened && root.mode === "apps")
                root.refreshResults();
        }
    }

    Process {
        id: clipboardList
        command: ["cliphist", "list"]
        stdout: StdioCollector {
            onStreamFinished: root.setClipboardEntries(text)
        }
    }

    Process {
        id: clipboardCopy
    }

    Process {
        id: clipboardDelete
        onExited: refreshTimer.restart()
    }

    Process {
        id: clipboardClear
        command: ["cliphist", "wipe"]
        onExited: refreshTimer.restart()
    }

    Timer {
        id: refreshTimer
        interval: 80
        onTriggered: root.refreshClipboard()
    }

    Rectangle {
        id: pickerCard
        anchors.fill: parent
        radius: 14
        color: Theme.popupBg
        border.width: 2
        border.color: Theme.lavender

        FocusScope {
            anchors.fill: parent
            focus: root.opened

            Column {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 14

                Row {
                    width: parent.width

                    Text {
                        width: parent.width - (root.mode === "clipboard" ? clearHistory.width + 12 : 0)
                        text: root.mode === "apps" ? "󰣇  Applications" : "󰆍  Clipboard history"
                        color: Theme.text
                        font.family: Theme.fontFamily
                        font.pixelSize: 18
                        font.bold: true
                    }

                    Rectangle {
                        id: clearHistory
                        visible: root.mode === "clipboard"
                        width: visible ? clearText.implicitWidth + 18 : 0
                        height: 28
                        radius: 7
                        color: clearMouse.containsMouse ? Theme.surface1 : Theme.surface0
                        border.width: 1
                        border.color: Theme.borderMuted

                        Text {
                            id: clearText
                            anchors.centerIn: parent
                            text: "Clear all"
                            color: Theme.red
                            font.family: Theme.fontFamily
                            font.pixelSize: 12
                        }

                        MouseArea {
                            id: clearMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: root.clearClipboard()
                        }
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 46
                    radius: 8
                    color: Theme.surface0
                    border.width: 1
                    border.color: searchInput.activeFocus ? Theme.lavender : Theme.borderMuted

                    Text {
                        anchors.left: parent.left
                        anchors.leftMargin: 14
                        anchors.verticalCenter: parent.verticalCenter
                        text: "󰍉"
                        color: Theme.lavender
                        font.family: Theme.fontFamily
                        font.pixelSize: 18
                    }

                    TextInput {
                        id: searchInput
                        anchors.left: parent.left
                        anchors.leftMargin: 44
                        anchors.right: parent.right
                        anchors.rightMargin: 14
                        anchors.verticalCenter: parent.verticalCenter
                        color: Theme.text
                        font.family: Theme.fontFamily
                        font.pixelSize: 15
                        selectByMouse: true
                        clip: true
                        onTextChanged: {
                            root.searchText = text;
                            if (root.opened)
                                root.refreshResults();
                        }

                        Keys.onPressed: event => {
                            if (event.key === Qt.Key_Down) {
                                root.moveSelection(1);
                                event.accepted = true;
                            } else if (event.key === Qt.Key_Up) {
                                root.moveSelection(-1);
                                event.accepted = true;
                            } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                                root.activate(root.selectedIndex);
                                event.accepted = true;
                            } else if (event.key === Qt.Key_Escape) {
                                root.close();
                                event.accepted = true;
                            } else if (event.key === Qt.Key_Delete) {
                                root.deleteSelected();
                                event.accepted = root.mode === "clipboard";
                            }
                        }
                    }

                    Text {
                        anchors.left: parent.left
                        anchors.leftMargin: 44
                        anchors.verticalCenter: parent.verticalCenter
                        visible: searchInput.text.length === 0
                        text: root.mode === "apps" ? "Search applications" : "Search clipboard history"
                        color: Theme.overlay1
                        font.family: Theme.fontFamily
                        font.pixelSize: 15
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 424
                    radius: 9
                    color: Theme.base
                    border.width: 1
                    border.color: Theme.borderMuted
                    clip: true

                    ListView {
                        id: resultList
                        anchors.fill: parent
                        anchors.margins: 6
                        spacing: 4
                        clip: true
                        model: root.results

                        delegate: Rectangle {
                            id: resultRow
                            required property var modelData
                            required property int index
                            width: resultList.width
                            height: 58
                            radius: 7
                            color: index === root.selectedIndex || rowMouse.containsMouse ? Theme.surface1 : Theme.base
                            border.width: index === root.selectedIndex ? 1 : 0
                            border.color: Theme.lavender

                            Row {
                                anchors.fill: parent
                                anchors.leftMargin: 12
                                anchors.rightMargin: 12
                                spacing: 12

                                Rectangle {
                                    width: 34
                                    height: 34
                                    anchors.verticalCenter: parent.verticalCenter
                                    radius: 6
                                    color: Theme.surface0

                                    Image {
                                        anchors.fill: parent
                                        anchors.margins: 5
                                        visible: resultRow.modelData.kind === "app"
                                        source: visible ? Quickshell.iconPath(resultRow.modelData.entry.icon, true) : ""
                                        fillMode: Image.PreserveAspectFit
                                    }

                                    Text {
                                        anchors.centerIn: parent
                                        visible: resultRow.modelData.kind === "clipboard"
                                        text: resultRow.modelData.image ? "󰋩" : "󰆏"
                                        color: Theme.lavender
                                        font.family: Theme.fontFamily
                                        font.pixelSize: 18
                                    }
                                }

                                Column {
                                    width: parent.width - 46
                                    anchors.verticalCenter: parent.verticalCenter
                                    spacing: 2

                                    Text {
                                        width: parent.width
                                        text: resultRow.modelData.kind === "app"
                                            ? resultRow.modelData.entry.name
                                            : (resultRow.modelData.image ? "Image clipboard entry" : resultRow.modelData.preview.replace(/\n/g, " ↵ "))
                                        color: Theme.text
                                        font.family: Theme.fontFamily
                                        font.pixelSize: 14
                                        elide: Text.ElideRight
                                    }

                                    Text {
                                        width: parent.width
                                        visible: resultRow.modelData.kind === "app"
                                        text: resultRow.modelData.kind === "app"
                                            ? (resultRow.modelData.entry.genericName || resultRow.modelData.entry.keywords.join(", "))
                                            : ""
                                        color: Theme.subtext0
                                        font.family: Theme.fontFamily
                                        font.pixelSize: 12
                                        elide: Text.ElideRight
                                    }
                                }
                            }

                            MouseArea {
                                id: rowMouse
                                anchors.fill: parent
                                hoverEnabled: true
                                onEntered: root.selectedIndex = index
                                onClicked: root.activate(index)
                            }
                        }
                    }

                    Text {
                        anchors.centerIn: parent
                        visible: root.results.length === 0
                        text: root.mode === "apps" ? "No matching applications" : "No matching clipboard entries"
                        color: Theme.overlay1
                        font.family: Theme.fontFamily
                        font.pixelSize: 14
                    }
                }

                Text {
                    text: root.mode === "apps"
                        ? "↑/↓ navigate   Enter launch   Esc close"
                        : "↑/↓ navigate   Enter copy   Delete remove   Esc close"
                    color: Theme.overlay1
                    font.family: Theme.fontFamily
                    font.pixelSize: 12
                }
            }
        }
    }
}
