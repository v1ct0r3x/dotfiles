import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Services.Notifications
import Quickshell.Hyprland

ShellRoot {
    id: root
    property var notifications: []

    function addNotification(notification) {
        notification.tracked = true;
        notifications = [notification].concat(notifications).slice(0, 5);
    }

    function removeNotification(notification) {
        notifications = notifications.filter(item => item !== notification);
        if (notification.tracked)
            notification.tracked = false;
    }
    Services {
        id: services
        controlCenterExpanded: bar.expanded
    }

    NotificationServer {
        id: notificationServer
        actionsSupported: true
        actionIconsSupported: true
        bodyMarkupSupported: true
        bodyImagesSupported: true
        imageSupported: true
        onNotification: notification => root.addNotification(notification)
    }

    Picker {
        id: picker
    }

    PanelWindow {
        id: osdWindow
        anchors.top: true
        margins.top: 50
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
        implicitWidth: osd.implicitWidth
        implicitHeight: osd.implicitHeight
        color: "transparent"
        mask: Region {}

        Osd {
            id: osd
        }
    }

    PanelWindow {
        id: notificationWindow
        anchors.top: true
        margins.top: 50
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
        implicitWidth: 360
        implicitHeight: 600
        color: "transparent"
        visible: root.notifications.length > 0
        mask: Region { item: notificationColumn }

        Column {
            id: notificationColumn
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 8

            Repeater {
                model: root.notifications

                delegate: NotificationPopup {
                    required property var modelData
                    notification: modelData
                    onDismissed: root.removeNotification(modelData)
                }
            }
        }
    }

    HyprlandFocusGrab {
        windows: [bar, picker]
        active: bar.expanded || trayMenu.visible || picker.opened
        onCleared: {
            trayMenu.close();
            bar.expanded = false;
            picker.close();
        }
    }

    IpcHandler {
        target: "shell"

        function toggleControlCenter(): void {
            trayMenu.close();
            bar.pillVisible = true;
            bar.expanded = !bar.expanded;
            if (bar.expanded)
                Qt.callLater(() => keyScope.forceActiveFocus());
        }

        function togglePill(): void {
            if (bar.pillVisible) {
                trayMenu.close();
                bar.expanded = false;
            }
            bar.pillVisible = !bar.pillVisible;
        }

        function toggleLauncher(): void {
            picker.toggle("apps");
        }

        function toggleClipboard(): void {
            picker.toggle("clipboard");
        }

        function volumeUp(): void {
            services.setVolume(services.volume + 5);
            osd.show(services.volumeIcon, "Volume", services.volume);
        }

        function volumeDown(): void {
            services.setVolume(services.volume - 5);
            osd.show(services.volumeIcon, "Volume", services.volume);
        }

        function toggleMute(): void {
            services.toggleMute();
            osd.show(services.volumeMuted ? "󰝟" : services.volumeIcon, services.volumeMuted ? "Muted" : "Volume", services.volume);
        }

        function toggleMicrophoneMute(): void {
            services.toggleMicrophoneMute();
            osd.show(services.microphoneMuted ? "󰍭" : "󰍬", services.microphoneMuted ? "Microphone muted" : "Microphone", services.microphoneMuted ? 0 : 100);
        }

        function brightnessUp(): void {
            services.setBrightness(services.brightness + 5);
            osd.show(services.brightnessIcon, "Brightness", services.brightness);
        }

        function brightnessDown(): void {
            services.setBrightness(services.brightness - 5);
            osd.show(services.brightnessIcon, "Brightness", services.brightness);
        }

        function toggleAirplaneMode(): void {
            services.toggleAirplaneMode();
            let enabled = services.wifiEnabled || services.bluetoothEnabled;
            osd.show(enabled ? "󰀝" : "󰀞", enabled ? "Airplane mode off" : "Airplane mode on", enabled ? 100 : 0);
        }

        function toggleNightLight(): void {
            services.toggleNightLight();
            osd.show(services.nightLightEnabled ? "󰖔" : "󰖙", services.nightLightEnabled ? "Night light on" : "Night light off", services.nightLightEnabled ? 100 : 0);
        }
    }

    PanelWindow {
        id: bar
        anchors.top: true
        margins.top: 6
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Top
        WlrLayershell.keyboardFocus: (expanded || trayMenu.visible)
            ? WlrKeyboardFocus.OnDemand
            : WlrKeyboardFocus.None

        // Collapsed by default (top-center pill)
        property bool expanded: false
        property bool pillVisible: true
        visible: pillVisible

        onExpandedChanged: {
            if (expanded) {
                keyScope.forceActiveFocus();
            }
        }

        implicitWidth: expanded
            ? 440
            : Math.max(pill.implicitWidth, trayMenu.visible ? trayMenu.implicitWidth : 0)
        implicitHeight: pill.implicitHeight
                        + (trayMenu.visible ? 8 + trayMenu.implicitHeight : 0)
                        + (expanded ? 8 + controlCenter.implicitHeight : 0)
        color: "transparent"
        mask: Region {
            Region {
                x: pill.x; y: pill.y; width: pill.width; height: pill.height; radius: pill.radius
            }
            Region {
                x: trayMenu.x; y: trayMenu.y
                width: trayMenu.visible ? trayMenu.width : 0
                height: trayMenu.visible ? trayMenu.height : 0
                radius: trayMenu.radius
            }
            Region {
                x: controlCenter.x; y: controlCenter.y
                width: controlCenter.visible ? controlCenter.width : 0
                height: controlCenter.visible ? controlCenter.height : 0
                radius: controlCenter.radius
            }
        }

        FocusScope {
            id: keyScope
            anchors.fill: parent
            focus: true

            Keys.onEscapePressed: event => {
                if (trayMenu.visible) {
                    trayMenu.close();
                    event.accepted = true;
                } else {
                    bar.expanded = false;
                }
            }

            Column {
                anchors.top: parent.top
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 8

                PillBar {
                    id: pill
                    anchors.horizontalCenter: parent.horizontalCenter
                    services: services
                    parentWindow: bar
                    expanded: bar.expanded
                    onClicked: {
                        bar.expanded = !bar.expanded;
                    }
                    onTrayMenuRequested: trayItem => {
                        trayMenu.open(trayItem);
                        Qt.callLater(() => keyScope.forceActiveFocus());
                    }
                }

                TrayMenu {
                    id: trayMenu
                    parentWindow: bar
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                ControlCenter {
                    id: controlCenter
                    visible: bar.expanded
                    services: services
                    onCloseRequested: {
                        bar.expanded = false;
                    }
                }
            }
        }
    }
}
