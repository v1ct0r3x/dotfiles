import QtQuick
import Quickshell
import Quickshell.Io

Item {
    id: root

    readonly property string scriptPath: Quickshell.shellPath("scripts/manager.py")
    property bool controlCenterExpanded: false

    onControlCenterExpandedChanged: {
        if (controlCenterExpanded) {
            if (!batProc.running) batProc.running = true;
            if (!volGetProc.running) volGetProc.running = true;
            if (!briGetProc.running) briGetProc.running = true;
            if (!wifiProc.running) wifiProc.running = true;
            if (!btProc.running) btProc.running = true;
            if (!nightLightProc.running) nightLightProc.running = true;
        }
    }

    // ==========================================
    // TIME & DATE (User format: 23:44)
    // ==========================================
    property string clockTime: "00:00"
    property string clockDate: ""
    property string fullDate: ""
    property var todayDate: new Date()
    property int _lastClockMinute: -1
    property int _lastClockDay: -1

    Timer {
        id: clockTimer
        interval: 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            let d = new Date();
            let min = d.getMinutes();
            let day = d.getDate();
            if (min === root._lastClockMinute && day === root._lastClockDay) {
                return;
            }
            root._lastClockMinute = min;
            root._lastClockDay = day;
            root.todayDate = d;

            let hours = String(d.getHours()).padStart(2, '0');
            let minutes = String(min).padStart(2, '0');
            root.clockTime = hours + ":" + minutes;

            const days = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];
            const months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
            root.clockDate = days[d.getDay()] + " " + day + " " + months[d.getMonth()];

            const fullDays = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"];
            const fullMonths = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"];
            root.fullDate = fullDays[d.getDay()] + ", " + fullMonths[d.getMonth()] + " " + day + ", " + d.getFullYear();
        }
    }

    // ==========================================
    // BATTERY & CHARGE LIMIT (80%)
    // ==========================================
    property int batteryLevel: 100
    property string batteryStatus: "Not charging"
    property bool isCharging: false
    property string batteryIcon: "󰁹"
    property color batteryColor: Theme.green
    property bool chargeLimitEnabled: false
    property int chargeLimitThreshold: 100

    function updateBatteryIcon() {
        let pct = root.batteryLevel;
        let charging = root.isCharging;

        if (charging) {
            root.batteryIcon = "󰂄";
            root.batteryColor = Theme.green;
            return;
        }

        if (pct >= 90) {
            root.batteryIcon = "󰁹";
            root.batteryColor = Theme.green;
        } else if (pct >= 75) {
            root.batteryIcon = "󰂁";
            root.batteryColor = Theme.green;
        } else if (pct >= 60) {
            root.batteryIcon = "󰁿";
            root.batteryColor = Theme.lavender;
        } else if (pct >= 45) {
            root.batteryIcon = "󰁾";
            root.batteryColor = Theme.lavender;
        } else if (pct >= 30) {
            root.batteryIcon = "󰁽";
            root.batteryColor = Theme.yellow;
        } else if (pct >= 15) {
            root.batteryIcon = "󰁻";
            root.batteryColor = Theme.yellow;
        } else {
            root.batteryIcon = "󰁺";
            root.batteryColor = Theme.red;
        }
    }

    Process {
        id: batProc
        command: [
            "sh", "-c",
            "cat /sys/class/power_supply/BAT0/capacity 2>/dev/null | tr -d '\\n'; echo -n '|||'; " +
            "cat /sys/class/power_supply/BAT0/status 2>/dev/null | tr -d '\\n'; echo -n '|||'; " +
            "(cat /sys/class/power_supply/BAT0/charge_control_end_threshold 2>/dev/null || " +
            "cat /sys/class/power_supply/BAT0/charge_stop_threshold 2>/dev/null || echo 100) | tr -d '\\n'"
        ]
        running: true
        stdout: SplitParser {
            onRead: data => {
                let parts = data.trim().split("|||");
                if (parts.length >= 1) {
                    let val = parseInt(parts[0]);
                    if (!isNaN(val)) root.batteryLevel = Math.max(0, Math.min(100, val));
                }
                if (parts.length >= 2) {
                    let st = parts[1].trim();
                    root.batteryStatus = st.length > 0 ? st : "Not charging";
                    root.isCharging = (st === "Charging");
                }
                if (parts.length >= 3 && !setChargeLimitProc.running) {
                    let limit = parseInt(parts[2]);
                    if (!isNaN(limit)) {
                        root.chargeLimitThreshold = limit;
                        root.chargeLimitEnabled = (limit <= 80);
                    }
                }
                root.updateBatteryIcon();
            }
        }
    }

    Process {
        id: setChargeLimitProc
        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    let res = JSON.parse(text.trim());
                    if (!res.ok) {
                        Quickshell.execDetached([
                            "notify-send", "-u", "normal",
                            "Charge Limit",
                            res.error || "Failed to update charge limit"
                        ]);
                    }
                } catch (e) {}
                if (!batProc.running) batProc.running = true;
            }
        }
        onExited: (exitCode, exitStatus) => {
            if (exitCode !== 0 && !batProc.running) {
                batProc.running = true;
            }
        }
    }

    function toggleChargeLimit() {
        if (setChargeLimitProc.running) return;
        let newTarget = root.chargeLimitEnabled ? 100 : 80;
        root.chargeLimitEnabled = !root.chargeLimitEnabled;
        root.chargeLimitThreshold = newTarget;
        setChargeLimitProc.command = ["python3", root.scriptPath, "set-charge-limit", newTarget.toString()];
        setChargeLimitProc.running = true;
    }

    Timer {
        interval: root.controlCenterExpanded ? 5000 : 10000
        running: true
        repeat: true
        onTriggered: {
            if (!batProc.running) batProc.running = true;
        }
    }

    // ==========================================
    // AUDIO / VOLUME
    // ==========================================
    property int volume: 50
    property bool volumeMuted: false
    property string volumeIcon: "󰕾"
    property int _pendingVolume: 50

    function updateVolumeIcon() {
        if (root.volumeMuted || root.volume === 0) {
            root.volumeIcon = "󰝟";
        } else if (root.volume > 60) {
            root.volumeIcon = "󰕾";
        } else if (root.volume > 25) {
            root.volumeIcon = "󰖀";
        } else {
            root.volumeIcon = "󰕿";
        }
    }

    Process {
        id: volGetProc
        command: ["wpctl", "get-volume", "@DEFAULT_AUDIO_SINK@"]
        running: true
        stdout: SplitParser {
            onRead: data => {
                if (volSetTimer.running) return;
                let text = data.trim();
                let parts = text.split(" ");
                if (parts.length >= 2) {
                    let v = parseFloat(parts[1]);
                    if (!isNaN(v)) {
                        root.volume = Math.round(v * 100);
                    }
                }
                root.volumeMuted = text.includes("[MUTED]");
                root.updateVolumeIcon();
            }
        }
    }

    Timer {
        id: volSetTimer
        interval: 40
        repeat: false
        onTriggered: {
            Quickshell.execDetached(["wpctl", "set-volume", "@DEFAULT_AUDIO_SINK@", (root._pendingVolume / 100).toFixed(2)]);
        }
    }

    function setVolume(pct) {
        pct = Math.max(0, Math.min(100, pct));
        root.volume = pct;
        root._pendingVolume = pct;
        root.updateVolumeIcon();
        volSetTimer.restart();
    }

    function toggleMute() {
        root.volumeMuted = !root.volumeMuted;
        root.updateVolumeIcon();
        Quickshell.execDetached(["wpctl", "set-mute", "@DEFAULT_AUDIO_SINK@", "toggle"]);
    }

    property bool microphoneMuted: false

    function toggleMicrophoneMute() {
        root.microphoneMuted = !root.microphoneMuted;
        Quickshell.execDetached(["wpctl", "set-mute", "@DEFAULT_AUDIO_SOURCE@", "toggle"]);
    }

    function openAudioSettings() {
        Quickshell.execDetached(["pavucontrol", "-t", "3"]);
    }

    Timer {
        interval: 2000
        running: root.controlCenterExpanded
        repeat: true
        onTriggered: {
            if (!volGetProc.running) volGetProc.running = true;
        }
    }

    // ==========================================
    // BRIGHTNESS
    // ==========================================
    property int brightness: 50
    property string brightnessIcon: "󰃠"
    property int _pendingBrightness: 50

    function updateBrightnessIcon() {
        if (root.brightness > 66) {
            root.brightnessIcon = "󰃠";
        } else if (root.brightness > 33) {
            root.brightnessIcon = "󰃟";
        } else {
            root.brightnessIcon = "󰃞";
        }
    }

    Process {
        id: briGetProc
        command: ["sh", "-c", "brightnessctl -m | cut -d, -f4"]
        running: true
        stdout: SplitParser {
            onRead: data => {
                if (briSetTimer.running) return;
                let val = parseInt(data.replace("%", "").trim());
                if (!isNaN(val)) {
                    root.brightness = Math.max(1, Math.min(100, val));
                    root.updateBrightnessIcon();
                }
            }
        }
    }

    Timer {
        id: briSetTimer
        interval: 40
        repeat: false
        onTriggered: {
            Quickshell.execDetached(["brightnessctl", "set", root._pendingBrightness + "%"]);
        }
    }

    function setBrightness(pct) {
        pct = Math.max(1, Math.min(100, pct));
        root.brightness = pct;
        root._pendingBrightness = pct;
        root.updateBrightnessIcon();
        briSetTimer.restart();
    }

    Timer {
        interval: 2500
        running: root.controlCenterExpanded
        repeat: true
        onTriggered: {
            if (!briGetProc.running) briGetProc.running = true;
        }
    }

    // ==========================================
    // NIGHT LIGHT (hyprsunset)
    // ==========================================
    property bool nightLightEnabled: false
    property int nightLightTemp: 4500
    property int _pendingNightLightTemp: 4500

    Process {
        id: nightLightProc
        command: ["sh", "-c", "pgrep -x hyprsunset >/dev/null 2>&1 && echo 1 || echo 0"]
        running: true
        stdout: SplitParser {
            onRead: data => {
                root.nightLightEnabled = (data.trim() === "1");
            }
        }
    }

    Timer {
        id: nightLightSetTimer
        interval: 40
        repeat: false
        onTriggered: {
            if (!root.nightLightEnabled) return;
            let t = root._pendingNightLightTemp;
            Quickshell.execDetached([
                "sh", "-c",
                "if pgrep -x hyprsunset >/dev/null 2>&1; then hyprctl hyprsunset temperature " + t + "; else hyprsunset -t " + t + " & fi"
            ]);
        }
    }

    function setNightLightTemp(temp) {
        temp = Math.max(2500, Math.min(6500, Math.round(temp)));
        root.nightLightTemp = temp;
        root._pendingNightLightTemp = temp;
        if (!root.nightLightEnabled) {
            root.nightLightEnabled = true;
        }
        nightLightSetTimer.restart();
    }

    function toggleNightLight() {
        let next = !root.nightLightEnabled;
        root.nightLightEnabled = next;
        if (next) {
            Quickshell.execDetached(["hyprsunset", "-t", root.nightLightTemp.toString()]);
        } else {
            nightLightSetTimer.stop();
            Quickshell.execDetached(["pkill", "-x", "hyprsunset"]);
        }
    }

    // ==========================================
    // WI-FI / NETWORK (Independent UI)
    // ==========================================
    property bool wifiEnabled: true
    property string wifiSsid: ""
    property string wifiIcon: "󰤨"
    property var wifiNetworks: []
    signal wifiConnectFailed(string ssid, string error)

    Process {
        id: wifiProc
        command: ["sh", "-c", "nmcli radio wifi | tr -d '\\n'; echo -n '|||'; nmcli -t -f active,ssid dev wifi 2>/dev/null | grep '^yes' | cut -d: -f2- | tr -d '\\n'"]
        running: true
        stdout: SplitParser {
            onRead: data => {
                let parts = data.trim().split("|||");
                if (parts.length >= 1) {
                    root.wifiEnabled = (parts[0].trim() === "enabled");
                }
                if (parts.length >= 2 && parts[1].trim().length > 0) {
                    root.wifiSsid = parts[1].trim();
                } else {
                    root.wifiSsid = "";
                }

                if (!root.wifiEnabled) {
                    root.wifiIcon = "󰤮";
                } else if (root.wifiSsid.length > 0) {
                    root.wifiIcon = "󰤨";
                } else {
                    root.wifiIcon = "󰤫";
                }
            }
        }
    }

    Process {
        id: wifiListProc
        command: ["python3", root.scriptPath, "wifi-list"]
        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    root.wifiNetworks = JSON.parse(text.trim());
                } catch (e) {}
            }
        }
    }

    Process {
        id: wifiConnectProc
        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    let res = JSON.parse(text.trim());
                    if (!res.ok) {
                        root.wifiConnectFailed(res.ssid || "", res.error || "Connection failed");
                    }
                } catch (e) {}
                refreshWifiTimer.restart();
            }
        }
    }

    function refreshWifiList() {
        if (!wifiListProc.running) wifiListProc.running = true;
    }

    function connectWifi(ssid, password) {
        if (wifiConnectProc.running) return;
        let args = ["python3", root.scriptPath, "wifi-connect", ssid];
        if (password && password.length > 0) {
            args.push(password);
        }
        wifiConnectProc.command = args;
        wifiConnectProc.running = true;
    }

    function disconnectWifi() {
        Quickshell.execDetached(["python3", root.scriptPath, "wifi-disconnect"]);
        refreshWifiTimer.restart();
    }

    function toggleWifi() {
        let newState = !root.wifiEnabled;
        root.wifiEnabled = newState;
        if (!newState) root.wifiSsid = "";
        Quickshell.execDetached(["nmcli", "radio", "wifi", newState ? "on" : "off"]);
        refreshWifiTimer.restart();
    }

    Timer {
        id: refreshWifiTimer
        interval: 1500
        repeat: false
        onTriggered: {
            if (!wifiProc.running) wifiProc.running = true;
            if (!wifiListProc.running) wifiListProc.running = true;
        }
    }

    Timer {
        id: wifiCheckTimer
        interval: 3500
        running: root.controlCenterExpanded
        repeat: true
        onTriggered: {
            if (!wifiProc.running) wifiProc.running = true;
        }
    }

    // ==========================================
    // BLUETOOTH (Independent UI)
    // ==========================================
    property bool bluetoothEnabled: false
    property string bluetoothDevice: ""
    property string bluetoothIcon: "󰂯"
    property var bluetoothDevices: []

    Process {
        id: btProc
        command: ["sh", "-c", "bluetoothctl show 2>/dev/null | grep -c 'Powered: yes' | tr -d '\\n'; echo -n '|||'; bluetoothctl devices Connected 2>/dev/null | head -n1 | cut -d' ' -f3- | tr -d '\\n'"]
        running: true
        stdout: SplitParser {
            onRead: data => {
                let parts = data.trim().split("|||");
                if (parts.length >= 1) {
                    root.bluetoothEnabled = (parts[0].trim() === "1");
                }
                if (parts.length >= 2 && parts[1].trim().length > 0) {
                    root.bluetoothDevice = parts[1].trim();
                } else {
                    root.bluetoothDevice = "";
                }

                if (!root.bluetoothEnabled) {
                    root.bluetoothIcon = "󰂲";
                } else if (root.bluetoothDevice.length > 0) {
                    root.bluetoothIcon = "󰂱";
                } else {
                    root.bluetoothIcon = "󰂯";
                }
            }
        }
    }

    Process {
        id: btListProc
        command: ["python3", root.scriptPath, "bt-list"]
        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    root.bluetoothDevices = JSON.parse(text.trim());
                } catch (e) {}
            }
        }
    }

    function refreshBtList() {
        if (!btListProc.running) btListProc.running = true;
    }

    function connectBt(mac) {
        Quickshell.execDetached(["python3", root.scriptPath, "bt-connect", mac]);
        refreshBtTimer.restart();
    }

    function disconnectBt(mac) {
        Quickshell.execDetached(["python3", root.scriptPath, "bt-disconnect", mac]);
        refreshBtTimer.restart();
    }

    function toggleBluetooth() {
        let newState = !root.bluetoothEnabled;
        root.bluetoothEnabled = newState;
        Quickshell.execDetached(["bluetoothctl", "power", newState ? "on" : "off"]);
        refreshBtTimer.restart();
    }

    function toggleAirplaneMode() {
        let enableAirplaneMode = root.wifiEnabled || root.bluetoothEnabled;
        root.wifiEnabled = !enableAirplaneMode;
        root.bluetoothEnabled = !enableAirplaneMode;
        Quickshell.execDetached(["nmcli", "radio", "wifi", enableAirplaneMode ? "off" : "on"]);
        Quickshell.execDetached(["bluetoothctl", "power", enableAirplaneMode ? "off" : "on"]);
        refreshWifiTimer.restart();
        refreshBtTimer.restart();
    }

    Timer {
        id: refreshBtTimer
        interval: 2000
        repeat: false
        onTriggered: {
            if (!btProc.running) btProc.running = true;
            if (!btListProc.running) btListProc.running = true;
        }
    }

    Timer {
        id: btCheckTimer
        interval: 3500
        running: root.controlCenterExpanded
        repeat: true
        onTriggered: {
            if (!btProc.running) btProc.running = true;
        }
    }

    // ==========================================
    // SYSTEM ACTIONS
    // ==========================================
    function lockSession() {
        Quickshell.execDetached(["sh", "-c", "playerctl --all-players pause 2>/dev/null; hyprlock &"]);
    }

    function suspendSession() {
        Quickshell.execDetached(["systemctl", "suspend"]);
    }

    function rebootSession() {
        Quickshell.execDetached(["systemctl", "reboot"]);
    }

    function poweroffSession() {
        Quickshell.execDetached(["shutdown", "now"]);
    }
}
