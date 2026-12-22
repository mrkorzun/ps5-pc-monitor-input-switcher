#Requires AutoHotkey v2.0
#SingleInstance Force
; Автопереключение входа монитора BenQ RD280UG: ПК (DisplayPort) <-> PS5 (HDMI).
; Запуск: двойной клик по AutoHotkey64.exe в этой же папке.

; ===== НАСТРОЙКИ =====
CODE_PC  := 15   ; 0x0F = DisplayPort
CODE_PS5 := 17   ; 0x11 = HDMI
IP_FILE  := A_ScriptDir "\ps5_ip.txt"   ; одна строка: IP приставки
LOG_FILE := A_ScriptDir "\log.txt"
; =====================


PS5_IP := FileExist(IP_FILE) ? Trim(FileRead(IP_FILE), " `t`r`n") : ""
current := "pc"
ps5WasOnline := false
lastSwitch := 0

; Автозапуск вместе с Windows
lnk := A_Startup "\PS5-PC switch.lnk"
if !FileExist(lnk)
    FileCreateShortcut(A_AhkPath, lnk, A_ScriptDir, Chr(34) A_ScriptFullPath Chr(34))

Log("Старт. PS5_IP=" (PS5_IP = "" ? "(не задан)" : PS5_IP) "; текущий вход=" ReadInput())

SetTimer(CheckPS5, 3000)
A_IconTip := "PS5 <-> PC switch"

^!p:: SwitchTo("ps5")   ; Ctrl+Alt+P — показать PS5
^!o:: SwitchTo("pc")    ; Ctrl+Alt+O — показать ПК

SwitchTo(target) {
    global current, lastSwitch
    code := (target = "ps5") ? CODE_PS5 : CODE_PC
    ok := SetInput(code)
    Log("Переключение на " target " (код " code "): " (ok ? "OK" : "ОШИБКА DDC/CI"))
    current := target
    lastSwitch := A_TickCount
}

CheckPS5() {
    global ps5WasOnline, current
    ; синхронизируемся с реальным входом (если переключали кнопкой на мониторе)
    v := ReadInput()
    if (v = CODE_PS5)
        current := "ps5"
    else if (v = CODE_PC)
        current := "pc"

    if (PS5_IP = "")
        return
    online := IsOnline(PS5_IP)
    if (online != ps5WasOnline)
        Log("PS5 " (online ? "в сети" : "не в сети"))
    if (online && !ps5WasOnline)
        SwitchTo("ps5")
    else if (!online && ps5WasOnline && current = "ps5")
        SwitchTo("pc")
    ps5WasOnline := online
}

; Esc, пока на экране PS5 -> ПК (на ПК Esc работает как обычно)
#HotIf current = "ps5"
Esc:: SwitchTo("pc")
#HotIf

; ---------- DDC/CI через dxva2.dll ----------
GetPhysMon() {
    hMon := DllCall("MonitorFromPoint", "int64", 0, "uint", 1, "ptr")
    n := 0
    if !DllCall("dxva2\GetNumberOfPhysicalMonitorsFromHMONITOR", "ptr", hMon, "uint*", &n) || n < 1
        return 0
    buf := Buffer((A_PtrSize + 256) * n, 0)
    if !DllCall("dxva2\GetPhysicalMonitorsFromHMONITOR", "ptr", hMon, "uint", n, "ptr", buf)
        return 0
    return NumGet(buf, 0, "ptr")
}

SetInput(code) {
    h := GetPhysMon()
    if !h
        return false
    ok := DllCall("dxva2\SetVCPFeature", "ptr", h, "uchar", 0x60, "uint", code)
    DllCall("dxva2\DestroyPhysicalMonitor", "ptr", h)
    return ok
}

ReadInput() {
    h := GetPhysMon()
    if !h
        return -1
    cur := 0, mx := 0
    ok := DllCall("dxva2\GetVCPFeatureAndVCPFeatureReply", "ptr", h, "uchar", 0x60, "ptr", 0, "uint*", &cur, "uint*", &mx)
    DllCall("dxva2\DestroyPhysicalMonitor", "ptr", h)
    return ok ? (cur & 0xFF) : -1
}

IsOnline(ip) {
    try {
        for r in ComObjGet("winmgmts:").ExecQuery("Select StatusCode From Win32_PingStatus Where Address='" ip "' And Timeout=500")
            return r.StatusCode = 0
    }
    return false
}

Log(msg) {
    FileAppend(FormatTime(, "yyyy-MM-dd HH:mm:ss") "  " msg "`n", LOG_FILE, "UTF-8")
}

