#!/usr/bin/env python3
import json
import os
import re
import subprocess
import sys

ANSI_RE = re.compile(r"\x1b\[[0-9;]*m")


def _get_nm_saved_ssids():
    saved = set()
    try:
        out = subprocess.check_output(
            ["nmcli", "-t", "-f", "NAME,TYPE", "con", "show"],
            stderr=subprocess.DEVNULL,
        ).decode("utf-8", errors="ignore")
        for line in out.splitlines():
            parts = re.split(r"(?<!\\):", line)
            if len(parts) >= 2 and parts[-1].strip() in ("802-11-wireless", "wifi"):
                name = ":".join(parts[:-1]).replace(r"\:", ":").strip()
                if name:
                    saved.add(name)
    except Exception:
        pass
    return saved


def _get_iwd_saved_ssids():
    saved = set()
    try:
        out = subprocess.check_output(
            ["iwctl", "known-networks", "list"],
            stderr=subprocess.DEVNULL,
        ).decode("utf-8", errors="ignore")
        clean = ANSI_RE.sub("", out)
        lines = clean.splitlines()
        sec_col = None
        dash_count = 0
        for line in lines:
            stripped = line.strip()
            if not stripped:
                continue
            if set(stripped) == {"-"}:
                dash_count += 1
                continue
            if dash_count == 1 and "Security" in line:
                sec_col = line.index("Security")
                continue
            if dash_count >= 2:
                if sec_col is not None and len(line) > sec_col:
                    ssid = line[:sec_col].strip()
                else:
                    parts = line.split()
                    ssid = parts[0] if parts else ""
                if ssid:
                    saved.add(ssid)
    except Exception:
        pass
    return saved


def _get_iwd_station():
    try:
        out = subprocess.check_output(
            ["iwctl", "station", "list"],
            stderr=subprocess.DEVNULL,
        ).decode("utf-8", errors="ignore")
        clean = ANSI_RE.sub("", out)
        dash_count = 0
        for line in clean.splitlines():
            stripped = line.strip()
            if not stripped:
                continue
            if set(stripped) == {"-"}:
                dash_count += 1
                continue
            if dash_count >= 2:
                parts = stripped.split()
                if parts:
                    return parts[0]
    except Exception:
        pass
    return None


def get_wifi_list():
    try:
        out = subprocess.check_output(
            ["nmcli", "-t", "-f", "SSID,SIGNAL,SECURITY,IN-USE", "dev", "wifi", "list"],
            stderr=subprocess.DEVNULL,
        ).decode("utf-8", errors="ignore")
    except Exception:
        return []

    saved_ssids = _get_nm_saved_ssids() | _get_iwd_saved_ssids()

    nets = []
    seen = set()
    for line in out.splitlines():
        parts = re.split(r"(?<!\\):", line)
        if len(parts) >= 4:
            ssid = parts[0].replace(r"\:", ":").strip()
            if not ssid or ssid in seen:
                continue
            seen.add(ssid)
            try:
                sig = int(parts[1])
            except ValueError:
                sig = 0
            security = parts[2].strip()
            if security == "--":
                security = ""
            nets.append({
                "ssid": ssid,
                "signal": sig,
                "security": security,
                "active": parts[3].strip() == "*",
                "saved": ssid in saved_ssids,
            })

    # Sort active first, then saved, then highest signal
    nets.sort(key=lambda x: (not x["active"], not x["saved"], -x["signal"]))
    return nets


def wifi_connect(ssid, password=None):
    if password:
        res = subprocess.run(
            ["nmcli", "dev", "wifi", "connect", ssid, "password", password],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.PIPE,
        )
        if res.returncode == 0:
            return {"ok": True, "ssid": ssid}
        err = res.stderr.decode("utf-8", errors="ignore").strip()
        return {"ok": False, "ssid": ssid, "error": err or "Connection failed"}

    nm_saved = _get_nm_saved_ssids()
    iwd_saved = _get_iwd_saved_ssids()

    if ssid in nm_saved:
        res = subprocess.run(
            ["nmcli", "con", "up", "id", ssid],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.PIPE,
        )
        if res.returncode == 0:
            return {"ok": True, "ssid": ssid}

    if ssid in iwd_saved:
        station = _get_iwd_station()
        if station:
            res = subprocess.run(
                ["iwctl", "station", station, "connect", ssid],
                stdout=subprocess.DEVNULL,
                stderr=subprocess.PIPE,
            )
            if res.returncode == 0:
                return {"ok": True, "ssid": ssid}

    res = subprocess.run(
        ["nmcli", "dev", "wifi", "connect", ssid],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.PIPE,
    )
    if res.returncode == 0:
        return {"ok": True, "ssid": ssid}
    err = res.stderr.decode("utf-8", errors="ignore").strip()
    return {"ok": False, "ssid": ssid, "error": err or "Connection failed"}


def wifi_disconnect():
    try:
        out = subprocess.check_output(
            ["nmcli", "-t", "-f", "SSID,IN-USE", "dev", "wifi", "list"],
            stderr=subprocess.DEVNULL,
        ).decode("utf-8", errors="ignore")
        for line in out.splitlines():
            parts = re.split(r"(?<!\\):", line)
            if len(parts) >= 2 and parts[1].strip() == "*":
                ssid = parts[0].replace(r"\:", ":").strip()
                subprocess.run(
                    ["nmcli", "con", "down", "id", ssid],
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL,
                )
                break
    except Exception:
        pass


def get_bt_list():
    try:
        paired = subprocess.check_output(
            ["bluetoothctl", "devices"], stderr=subprocess.DEVNULL
        ).decode("utf-8", errors="ignore")
    except Exception:
        paired = ""
    try:
        connected = subprocess.check_output(
            ["bluetoothctl", "devices", "Connected"], stderr=subprocess.DEVNULL
        ).decode("utf-8", errors="ignore")
    except Exception:
        connected = ""

    conn_macs = set()
    for line in connected.splitlines():
        parts = line.split()
        if len(parts) >= 2:
            conn_macs.add(parts[1])

    devs = []
    for line in paired.splitlines():
        parts = line.split(" ", 2)
        if len(parts) >= 3:
            mac = parts[1]
            devs.append({
                "mac": mac,
                "name": parts[2],
                "connected": mac in conn_macs,
            })
    devs.sort(key=lambda x: (not x["connected"], x["name"].lower()))
    return devs


def bt_connect(mac):
    subprocess.run(
        ["bluetoothctl", "connect", mac],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )


def bt_disconnect(mac):
    subprocess.run(
        ["bluetoothctl", "disconnect", mac],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )


def get_charge_limit():
    for path in (
        "/sys/class/power_supply/BAT0/charge_control_end_threshold",
        "/sys/class/power_supply/BAT0/charge_stop_threshold",
    ):
        try:
            with open(path) as f:
                val = int(f.read().strip())
                return {"limit": val, "enabled": val <= 80}
        except Exception:
            continue
    return {"limit": 100, "enabled": False}


def set_charge_limit(target):
    end_paths = [
        p for p in (
            "/sys/class/power_supply/BAT0/charge_control_end_threshold",
            "/sys/class/power_supply/BAT0/charge_stop_threshold",
        )
        if os.path.exists(p)
    ]
    start_paths = [
        p for p in (
            "/sys/class/power_supply/BAT0/charge_control_start_threshold",
            "/sys/class/power_supply/BAT0/charge_start_threshold",
        )
        if os.path.exists(p)
    ]

    if not end_paths:
        return {"ok": False, "error": "No charge threshold sysfs file found"}

    start_target = 0 if target >= 100 else 75

    # On thinkpad_acpi, start must always be < end.
    # When enabling (target=80), lower start first if it's >= 80;
    # when disabling (target=100), raise end to 100 first, then lower start to 0.
    writes = []
    for p in end_paths:
        writes.append((p, target))
    for p in start_paths:
        writes.append((p, start_target))

    if all(os.access(p, os.W_OK) for p, _ in writes):
        try:
            for p, val in writes:
                with open(p, "w") as f:
                    f.write(f"{val}\n")
            return {"ok": True, "limit": target}
        except Exception as e:
            return {"ok": False, "error": str(e)}

    cmds = [f"printf '%s\\n' '{val}' > '{p}'" for p, val in writes]
    res = subprocess.run(
        ["pkexec", "sh", "-c", " && ".join(cmds)],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.PIPE,
    )
    if res.returncode == 0:
        return {"ok": True, "limit": target}

    err = res.stderr.decode("utf-8", errors="ignore").strip()
    return {
        "ok": False,
        "error": err or "Permission denied (install a polkit agent or add a udev rule)",
    }


if __name__ == "__main__":
    if len(sys.argv) < 2:
        sys.exit(1)

    action = sys.argv[1]
    if action == "wifi-list":
        print(json.dumps(get_wifi_list()))
    elif action == "wifi-connect":
        ssid = sys.argv[2]
        pwd = sys.argv[3] if len(sys.argv) > 3 else None
        res = wifi_connect(ssid, pwd)
        print(json.dumps(res))
        sys.exit(0 if res.get("ok") else 1)
    elif action == "wifi-disconnect":
        wifi_disconnect()
    elif action == "bt-list":
        print(json.dumps(get_bt_list()))
    elif action == "bt-connect":
        bt_connect(sys.argv[2])
    elif action == "bt-disconnect":
        bt_disconnect(sys.argv[2])
    elif action == "charge-limit":
        print(json.dumps(get_charge_limit()))
    elif action == "set-charge-limit":
        target = int(sys.argv[2])
        res = set_charge_limit(target)
        print(json.dumps(res))
        sys.exit(0 if res.get("ok") else 1)
