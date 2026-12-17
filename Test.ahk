
#Requires AutoHotkey v2.0
#SingleInstance Force
Persistent

global HUD := ""
global LastAC := -1
global LowBatteryAlertShown := false
global BatteryLimitAlertShown := false

; =====================================
; MODE SHORTCUTS
; =====================================

^!1::ManualSwitch("ECO")
^!2::ManualSwitch("BALANCED")
^!3::ManualSwitch("PERFORMANCE")

; MODE PREVIEW
F7::ShowHUD("ECO")
F8::ShowHUD("BALANCED")
F9::ShowHUD("PERFORMANCE")

; BATTERY ALERT TEST
^!F7::TestLowBattery()
^!F8::TestBatteryLimit()

; EXIT
^!Esc::ExitApp()


; =====================================
; STARTUP
; =====================================

CheckPowerStatus()
SetTimer(CheckPowerStatus, 250)


; =====================================
; TEST FUNCTIONS
; =====================================

TestLowBattery() {
    ShowAlert(
        "LOW BATTERY",
        "PLUG IN CHARGER",
        Chr(0x26A0) . Chr(0xFE0E),
        "FF465F"
    )
}

TestBatteryLimit() {
    ShowAlert(
        "BATTERY LIMIT",
        "UNPLUG CHARGER",
        Chr(0x26A1) . Chr(0xFE0E),
        "35E88A"
    )
}


; =====================================
; GET BATTERY STATUS
; =====================================

GetPowerStatus() {
    status := Buffer(12, 0)

    try {
        result := DllCall(
            "GetSystemPowerStatus",
            "Ptr",
            status.Ptr
        )

        if !result
            return false

        ac := NumGet(status, 0, "UChar")
        battery := NumGet(status, 2, "UChar")

        return {AC: ac, Battery: battery}
    }
    catch {
        return false
    }
}


; =====================================
; AUTO MODE + BATTERY ALERTS
; =====================================

CheckPowerStatus() {
    global LastAC
    global LowBatteryAlertShown
    global BatteryLimitAlertShown

    power := GetPowerStatus()

    if !IsObject(power)
        return

    ac := power.AC
    battery := power.Battery

    if (ac = 255)
        return

    ; AUTO MODE ONLY ON CHARGER CHANGE

    if (ac != LastAC) {
        LastAC := ac

        if (ac = 1) {
            ApplyMode("PERFORMANCE")
        }
        else if (ac = 0) {
            if (battery != 255 && battery > 50)
                ApplyMode("BALANCED")
            else
                ApplyMode("ECO")
        }
    }

    if (battery = 255)
        return

    ; RESET ALERT FLAGS

    if (ac = 1 || battery > 25)
        LowBatteryAlertShown := false

    if (ac = 0 || battery < 80)
        BatteryLimitAlertShown := false

    ; LOW BATTERY ALERT

    if (ac = 0 && battery <= 25 && !LowBatteryAlertShown) {
        LowBatteryAlertShown := true
        TestLowBattery()
    }

    ; BATTERY LIMIT ALERT

    if (ac = 1 && battery >= 80 && !BatteryLimitAlertShown) {
        BatteryLimitAlertShown := true
        TestBatteryLimit()
    }
}


; =====================================
; MANUAL MODE
; =====================================

ManualSwitch(mode) {
    ApplyMode(mode)
}


; =====================================
; APPLY POWER MODE
; =====================================

ApplyMode(mode) {

    if (mode = "ECO") {
        plan := "a1841308-3541-4fab-bc81-f71556f20b4a"
        brightness := 35
    }
    else if (mode = "BALANCED") {
        plan := "381b4222-f694-41f0-9685-ff5bb260df2e"
        brightness := 65
    }
    else if (mode = "PERFORMANCE") {
        plan := "8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c"
        brightness := 100
    }
    else {
        return
    }

    if SetPowerPlan(plan) {
        SetBrightness(brightness)
        ShowHUD(mode)
    }
    else {
        ShowAlert(
            "POWER PLAN ERROR",
            "CHECK WINDOWS POWER PLANS",
            Chr(0x26A0) . Chr(0xFE0E),
            "FF465F"
        )
    }
}


; =====================================
; WINDOWS POWER PLAN
; =====================================

SetPowerPlan(plan) {
    try {
        return RunWait(
            A_ComSpec ' /c powercfg /setactive ' plan,
            ,
            "Hide"
        ) = 0
    }
    catch {
        return false
    }
}


; =====================================
; SCREEN BRIGHTNESS
; =====================================

SetBrightness(value) {
    try {
        wmi := ComObjGet("winmgmts:\\.\root\WMI")

        monitors := wmi.ExecQuery(
            "SELECT * FROM WmiMonitorBrightnessMethods"
        )

        for monitor in monitors
            monitor.WmiSetBrightness(1, value)

        return true
    }
    catch {
        return false
    }
}


; =====================================
; MODE HUD
; =====================================

ShowHUD(mode) {

    if (mode = "ECO") {
        icon := Chr(0x267B) . Chr(0xFE0E)
        title := "ECO MODE"
        color := "35E88A"
    }
    else if (mode = "BALANCED") {
        icon := Chr(0x2696) . Chr(0xFE0E)
        title := "BALANCED MODE"
        color := "FFD34E"
    }
    else {
        icon := Chr(0x26A1) . Chr(0xFE0E)
        title := "HIGH PERFORMANCE"
        color := "FF465F"
    }

    CreateHUD(icon, title, "", color)
}


; =====================================
; BATTERY ALERT HUD
; =====================================

ShowAlert(title, subtitle, icon, color) {
    CreateHUD(icon, title, subtitle, color)
}


; =====================================
; HUD DESIGN
; =====================================

CreateHUD(icon, title, subtitle, color) {
    global HUD

    SetTimer(HideHUD, 0)

    if IsObject(HUD) {
        try HUD.Destroy()
    }

    width := 620
    height := 110

    HUD := Gui("+AlwaysOnTop -Caption +ToolWindow")
    HUD.BackColor := "151922"
    HUD.MarginX := 0
    HUD.MarginY := 0

    ; BACKGROUND
    HUD.AddText(
        "x0 y0 w620 h110 Background151922",
        ""
    )

    ; FULL RED BORDER
    HUD.AddText("x0 y0 w620 h3 BackgroundFF465F", "")
    HUD.AddText("x0 y0 w3 h110 BackgroundFF465F", "")
    HUD.AddText("x617 y0 w3 h110 BackgroundFF465F", "")
    HUD.AddText("x0 y107 w620 h3 BackgroundFF465F", "")

    ; ICON - SAME POSITION FOR ALL
    HUD.SetFont("s40 c" color, "Segoe UI Symbol")
    HUD.AddText(
        "x20 y10 w120 h90 Center +0x200 BackgroundTrans",
        icon
    )

    ; SEPARATOR - SAME POSITION
    HUD.AddText(
        "x155 y20 w2 h70 BackgroundFF465F",
        ""
    )

    ; =================================
    ; SINGLE LINE MODE - ORIGINAL POSITION
    ; =================================

    if (subtitle = "") {

        HUD.SetFont("s22 c" color " Bold", "Segoe UI")

        HUD.AddText(
            "x180 y35 w420 h40 +0x200 BackgroundTrans",
            title
        )
    }

    ; =================================
    ; TWO LINE BATTERY ALERT - CENTERED
    ; =================================

    else {

        ; MAIN TITLE
        HUD.SetFont("s22 c" color " Bold", "Segoe UI")

        HUD.AddText(
            "x180 y20 w420 h38 +0x200 BackgroundTrans",
            title
        )

        ; SUBTITLE
        HUD.SetFont("s13 cFFFFFF Bold", "Segoe UI")

        HUD.AddText(
            "x180 y59 w420 h25 +0x200 BackgroundTrans",
            subtitle
        )
    }

    ; EXACT SCREEN CENTER
    x := Round((A_ScreenWidth - width) / 2)
    y := Round((A_ScreenHeight - height) / 2)

    HUD.Show(
        "NA x" x " y" y " w" width " h" height
    )

    ; AUTO HIDE AFTER 2.5 SECONDS
    SetTimer(HideHUD, -2500)
}


; =====================================
; HIDE HUD
; =====================================

HideHUD() {
    global HUD

    SetTimer(HideHUD, 0)

    if IsObject(HUD) {
        try HUD.Destroy()
    }

    HUD := ""
}
