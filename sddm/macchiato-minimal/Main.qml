// Macchiato Minimal — SDDM theme matching the Hyprland / wofi / hyprlock setup
// Layout is designed for a 1600x1000 logical screen and scaled to the real one.

import QtQuick
import QtQuick.Controls

Rectangle {
    id: root
    width: 1600
    height: 1000
    color: "#181926"

    // ---- scaling & config ----
    readonly property real s: Math.min(width / 1600, height / 1000)
    readonly property string fontName: config.font || "monospace"
    readonly property color accent:   config.accent   || "#00ffff"
    readonly property color textCol:  config.text     || "#cad3f5"
    readonly property color subCol:   config.subtext  || "#a5adcb"
    readonly property color cardCol:  config.card     || "#cc24273a"
    readonly property color fieldCol: config.field    || "#cc363a4f"
    readonly property color checkCol: config.checking || "#eed49f"
    readonly property color errCol:   config.error    || "#ed8796"
    readonly property color capsCol:  config.capslock || "#f5a97f"

    // ---- state ----
    // Users: indexes 0..userCount-1 are SDDM's users, index == userCount means "other" (type a name)
    property int userIndex: 0
    readonly property int userCount: userRepeater.count
    readonly property bool manualUser: userIndex >= userCount
    readonly property string userName: manualUser ? userField.text
        : (userRepeater.count > 0 && userRepeater.itemAt(userIndex) ? userRepeater.itemAt(userIndex).uname : "")

    property int sessionIndex: sessionModel.lastIndex >= 0 ? sessionModel.lastIndex : 0
    readonly property string sessionName: sessionRepeater.count > 0 && sessionRepeater.itemAt(sessionIndex)
        ? sessionRepeater.itemAt(sessionIndex).sname : ""

    property bool checking: false
    property bool failed: false

    // Invisible helpers that read SDDM's user and session lists
    Item {
        visible: false
        Repeater {
            id: userRepeater
            model: userModel
            delegate: Item {
                property string uname: model.name
                Component.onCompleted: if (model.name === userModel.lastUser) root.userIndex = index
            }
        }
        Repeater {
            id: sessionRepeater
            model: sessionModel
            delegate: Item { property string sname: model.name }
        }
    }

    function switchUser(step) {
        var total = userCount + 1                 // + "other"
        userIndex = (userIndex + step + total) % total
        failed = false
        password.text = ""
        if (manualUser) userField.forceActiveFocus()
        else password.forceActiveFocus()
    }

    function cycleSession() {
        var n = sessionRepeater.count
        if (n < 2) return
        sessionIndex = (sessionIndex + 1) % n
    }

    function login() {
        if (userName.length === 0) { userField.forceActiveFocus(); return }
        if (password.text.length === 0) return
        failed = false
        checking = true
        sddm.login(userName, password.text, sessionIndex)
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            checking = false
            failed = true
            password.text = ""
            password.forceActiveFocus()
        }
        function onLoginSucceeded() { checking = false }
    }

    // ---- background: wallpaper, sharp, darkened ----
    Image {
        anchors.fill: parent
        source: config.background || ""
        fillMode: Image.PreserveAspectCrop
        asynchronous: false
    }
    Rectangle {
        anchors.fill: parent
        color: "black"
        opacity: config.dim !== undefined && config.dim !== "" ? parseFloat(config.dim) : 0.6
    }

    // ---- clock ----
    Text {
        id: clock
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        anchors.verticalCenterOffset: -230 * s
        color: textCol
        font.family: fontName
        font.pixelSize: 120 * s
        font.bold: true
        text: Qt.formatTime(new Date(), "HH:mm:ss")
    }
    Text {
        id: dateText
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        anchors.verticalCenterOffset: -130 * s
        color: textCol
        font.family: fontName
        font.pixelSize: 28 * s
        text: Qt.formatDate(new Date(), "dddd, dd MMMM")
    }
    Timer {
        interval: 1000; running: true; repeat: true
        onTriggered: {
            var now = new Date()
            clock.text = Qt.formatTime(now, "HH:mm:ss")
            dateText.text = Qt.formatDate(now, "dddd, dd MMMM")
        }
    }

    // ---- floating card ----
    Rectangle {
        id: card
        width: 380 * s
        height: 200 * s
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        anchors.verticalCenterOffset: 60 * s
        radius: 16 * s
        color: cardCol
        border.width: Math.max(1, 2 * s)
        border.color: accent

        // ---- user row:  ‹  Hi, oeuvre  ›   (or a username field for "other") ----
        Item {
            id: userRow
            width: 300 * s
            height: 40 * s
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 30 * s

            component Arrow: Text {
                signal clicked()
                width: 30 * root.s
                height: parent.height
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                color: arrowArea.containsMouse ? root.accent : root.subCol
                font.family: root.fontName
                font.pixelSize: 26 * root.s
                MouseArea {
                    id: arrowArea
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: parent.clicked()
                }
            }

            Arrow { anchors.left: parent.left;  text: "‹"; onClicked: root.switchUser(-1) }
            Arrow { anchors.right: parent.right; text: "›"; onClicked: root.switchUser(1) }

            Text {
                anchors.centerIn: parent
                visible: !root.manualUser
                color: textCol
                font.family: fontName
                font.pixelSize: 22 * s
                textFormat: Text.StyledText
                text: "Hi, <b>" + root.userName + "</b>"
            }

            TextField {
                id: userField
                objectName: "userField"
                visible: root.manualUser
                width: 220 * s
                height: 36 * s
                anchors.centerIn: parent
                horizontalAlignment: TextInput.AlignHCenter
                verticalAlignment: TextInput.AlignVCenter
                color: textCol
                font.family: fontName
                font.pixelSize: 17 * s
                placeholderText: "username"
                placeholderTextColor: subCol
                onAccepted: password.forceActiveFocus()
                Keys.onUpPressed: root.switchUser(-1)
                Keys.onDownPressed: root.switchUser(1)
                background: Rectangle {
                    radius: height / 2
                    color: fieldCol
                    border.width: 1
                    border.color: userField.activeFocus ? accent : subCol
                }
            }
        }

        TextField {
            id: password
            objectName: "password"
            width: 300 * s
            height: 48 * s
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 36 * s
            focus: true
            echoMode: TextInput.Password
            passwordCharacter: "•"
            horizontalAlignment: TextInput.AlignHCenter
            verticalAlignment: TextInput.AlignVCenter
            color: textCol
            font.family: fontName
            font.pixelSize: 18 * s
            placeholderText: "password…"
            placeholderTextColor: subCol
            enabled: !root.checking
            onAccepted: root.login()
            onTextEdited: root.failed = false
            // Up/Down arrows switch user while typing the password
            Keys.onUpPressed: root.switchUser(-1)
            Keys.onDownPressed: root.switchUser(1)
            background: Rectangle {
                radius: height / 2
                color: fieldCol
                border.width: Math.max(1, 2 * s)
                border.color: root.checking ? checkCol
                            : root.failed   ? errCol
                            : (keyboard && keyboard.capsLock) ? capsCol
                            : accent
            }
        }
    }

    // Status line under the card (wrong password / Caps Lock)
    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: card.bottom
        anchors.topMargin: 16 * s
        font.family: fontName
        font.pixelSize: 16 * s
        font.italic: true
        color: root.failed ? errCol : capsCol
        text: root.failed ? "wrong password"
            : (keyboard && keyboard.capsLock) ? "caps lock is on"
            : ""
    }

    Component.onCompleted: password.forceActiveFocus()

    // ---- footer: host · session · power ----
    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 30 * s
        spacing: 22 * s

        component FooterLink: Text {
            property bool shown: true
            signal clicked()
            visible: shown
            color: area.containsMouse ? root.accent : root.textCol
            font.family: root.fontName
            font.pixelSize: 16 * root.s
            MouseArea {
                id: area
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: parent.clicked()
            }
        }

        FooterLink { text: sddm.hostName; color: root.subCol }
        FooterLink { text: "session: " + root.sessionName; onClicked: root.cycleSession() }
        FooterLink { text: "suspend";  shown: sddm.canSuspend;  onClicked: sddm.suspend() }
        FooterLink { text: "reboot";   shown: sddm.canReboot;   onClicked: sddm.reboot() }
        FooterLink { text: "shutdown"; shown: sddm.canPowerOff; onClicked: sddm.powerOff() }
    }
}
