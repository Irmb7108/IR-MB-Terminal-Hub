import QtQuick
import QtQuick.Layouts

import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami
import org.kde.plasma.plasma5support as Plasma5Support

PlasmoidItem {
    id: root

    preferredRepresentation: compactRepresentation

    toolTipMainText: "IR-MB // TERMINAL HUB"

    toolTipSubText:
        "Left click: Terminal menu\n" +
        "Middle click: Alacritty"

    readonly property color bgColor: "#060F16"
    readonly property color surfaceColor: "#0B1920"
    readonly property color hoverColor: "#123039"
    readonly property color borderColor: "#193A43"

    readonly property color accent: "#25D8DF"
    readonly property color crimson: "#FF3344"
    readonly property color green: "#39E6A1"
    readonly property color amber: "#FFB773"

    readonly property color textColor: "#DCE6EA"
    readonly property color mutedColor: "#829BA6"

    readonly property var terminals: [
        {
            name: "Alacritty",
            desktop: "Alacritty.desktop",
            iconName: "Alacritty",
            number: "01",
            color: "#FF5263",
            cmd: "alacritty",
            pkg: "alacritty"
        },
        {
            name: "Ghostty",
            desktop: "com.mitchellh.ghostty.desktop",
            iconName: "com.mitchellh.ghostty",
            number: "02",
            color: "#78B7FF",
            cmd: "ghostty",
            pkg: "ghostty"
        },
        {
            name: "Kitty",
            desktop: "kitty.desktop",
            iconName: "kitty",
            number: "03",
            color: "#FFB773",
            cmd: "kitty",
            pkg: "kitty"
        },
        {
            name: "WezTerm",
            desktop: "org.wezfurlong.wezterm.desktop",
            iconName: "org.wezfurlong.wezterm",
            number: "04",
            color: "#BD93F9",
            cmd: "wezterm",
            pkg: "wezterm"
        },
        {
            name: "Konsole",
            desktop: "org.kde.konsole.desktop",
            iconName: "utilities-terminal",
            number: "05",
            color: "#25D8DF",
            cmd: "konsole",
            pkg: "konsole"
        },
        {
            name: "Foot",
            desktop: "foot.desktop",
            iconName: "foot",
            number: "06",
            color: "#39E6A1",
            cmd: "foot",
            pkg: "foot"
        }
    ]

    // Map of desktopId -> boolean (true when installed)
    property var installedMap: ({})
    property int readyCount: 0

    readonly property string checkCommand:
        "/bin/sh -c 'for c in alacritty ghostty kitty wezterm konsole foot; do " +
        "if command -v \"$c\" >/dev/null 2>&1; then printf \"%s=1\\n\" \"$c\"; " +
        "else printf \"%s=0\\n\" \"$c\"; fi; done'"

    function isInstalled(desktopId) {
        if (root.installedMap[desktopId] === undefined) {
            return true
        }
        return root.installedMap[desktopId] === true
    }

    function refreshInstalled() {
        checker.disconnectSource(root.checkCommand)
        checker.connectSource(root.checkCommand)
    }

    function findTerminal(desktopId) {
        for (let i = 0; i < root.terminals.length; i++) {
            if (root.terminals[i].desktop === desktopId) {
                return root.terminals[i]
            }
        }
        return null
    }

    // IR-MB Terminal Hub — Launcher V1.2

    Plasma5Support.DataSource {
        id: checker

        engine: "executable"
        connectedSources: []

        onNewData: function(sourceName, data) {
            const stdout = String(data["stdout"] || "")
            const lines = stdout.split(/\r?\n/)
            const byCmd = {}

            for (let i = 0; i < lines.length; i++) {
                const line = lines[i].trim()
                const eq = line.indexOf("=")
                if (eq > 0) {
                    const key = line.slice(0, eq)
                    const val = line.slice(eq + 1)
                    byCmd[key] = (val === "1")
                }
            }

            const nextMap = {}
            let count = 0

            for (let i = 0; i < root.terminals.length; i++) {
                const item = root.terminals[i]
                const ok = byCmd[item.cmd] === true
                nextMap[item.desktop] = ok
                if (ok) {
                    count++
                }
            }

            root.installedMap = nextMap
            root.readyCount = count

            disconnectSource(sourceName)
        }
    }

    Plasma5Support.DataSource {
        id: executable

        engine: "executable"
        connectedSources: []

        onNewData: function(sourceName, data) {
            const exitCode = data["exit code"]

            if (exitCode !== undefined && Number(exitCode) !== 0) {
                console.error(
                    "IR-MB: Launch failed:",
                    sourceName,
                    data["stderr"]
                )
            } else {
                console.log(
                    "IR-MB: Launch request completed:",
                    sourceName
                )
            }

            disconnectSource(sourceName)
        }
    }

    function installTerminal(term) {
        const pkg = term.pkg
        const name = term.name

        if (!/^[a-z0-9._+-]+$/.test(pkg)) {
            console.error("IR-MB: Invalid package name:", pkg)
            return
        }

        const installerScript =
            "printf '\\033[1;36m━━ IR-MB // TERMINAL HUB ━━\\033[0m\\n\\n';" +
            "printf 'Installing %s (%s)...\\n\\n' '" + name + "' '" + pkg + "';" +
            "if pacman -Si '" + pkg + "' >/dev/null 2>&1; then " +
                "sudo pacman -S --needed '" + pkg + "'; " +
            "elif command -v yay >/dev/null 2>&1; then " +
                "yay -S --needed '" + pkg + "'; " +
            "elif command -v paru >/dev/null 2>&1; then " +
                "paru -S --needed '" + pkg + "'; " +
            "else " +
                "printf 'No supported package manager/AUR helper found.\\n'; " +
            "fi;" +
            "printf '\\n'; read -n 1 -s -r -p 'Press any key to close...'; printf '\\n'"

        const escaped = installerScript.replace(/'/g, "'\\''")

        const command =
            "/usr/bin/systemd-run --user --collect --quiet -- /bin/sh -c '" +
            "if command -v konsole >/dev/null 2>&1; then exec konsole -e /bin/sh -c \"" + escaped.replace(/"/g, "\\\"") + "\"; " +
            "elif command -v alacritty >/dev/null 2>&1; then exec alacritty -e /bin/sh -c \"" + escaped.replace(/"/g, "\\\"") + "\"; " +
            "elif command -v kitty >/dev/null 2>&1; then exec kitty /bin/sh -c \"" + escaped.replace(/"/g, "\\\"") + "\"; " +
            "elif command -v wezterm >/dev/null 2>&1; then exec wezterm start -- /bin/sh -c \"" + escaped.replace(/"/g, "\\\"") + "\"; " +
            "elif command -v ghostty >/dev/null 2>&1; then exec ghostty -e /bin/sh -c \"" + escaped.replace(/"/g, "\\\"") + "\"; " +
            "elif command -v foot >/dev/null 2>&1; then exec foot /bin/sh -c \"" + escaped.replace(/"/g, "\\\"") + "\"; " +
            "elif command -v xterm >/dev/null 2>&1; then exec xterm -e /bin/sh -c \"" + escaped.replace(/"/g, "\\\"") + "\"; " +
            "fi'"

        console.log("IR-MB: Opening installer for", pkg)

        executable.connectSource(command)
        root.expanded = false
    }

    function launchTerminal(desktopId) {
        const term = findTerminal(desktopId)

        if (!term) {
            console.error(
                "IR-MB: Unknown terminal:",
                desktopId
            )
            return
        }

        if (!isInstalled(desktopId)) {
            installTerminal(term)
            return
        }

        const command =
            "/usr/bin/systemd-run --user --collect --quiet -- " +
            "/usr/bin/env " + term.cmd

        console.log("IR-MB: Launching", term.cmd)

        executable.connectSource(command)

        root.expanded = false
    }

    Component.onCompleted: refreshInstalled()

    onExpandedChanged: {
        if (root.expanded) {
            refreshInstalled()
        }
    }

    compactRepresentation: MouseArea {
        id: compact

        implicitWidth: 36
        implicitHeight: 36

        Layout.minimumWidth: 24
        Layout.minimumHeight: 24
        Layout.preferredWidth: 36
        Layout.preferredHeight: 36

        hoverEnabled: true

        acceptedButtons:
            Qt.LeftButton | Qt.MiddleButton

        cursorShape: Qt.PointingHandCursor

        property bool wasExpanded: false

        onPressed: function(mouse) {
            wasExpanded = root.expanded
        }

        onClicked: function(mouse) {
            if (mouse.button === Qt.MiddleButton) {
                root.launchTerminal(
                    "Alacritty.desktop"
                )
            } else {
                root.expanded = !wasExpanded
            }
        }

        Rectangle {
            anchors.fill: parent
            anchors.margins: 2

            radius: 9

            color: root.expanded
                ? "#243D48"
                : compact.containsMouse
                    ? "#19323A"
                    : "transparent"

            Behavior on color {
                ColorAnimation {
                    duration: 130
                }
            }
        }

        Image {
            anchors.centerIn: parent

            width: Math.min(
                parent.width,
                parent.height
            ) * 0.86

            height: width

            source: "../images/terminal-hub.svg"

            fillMode: Image.PreserveAspectFit

            smooth: true
            mipmap: true

            scale: compact.pressed
                ? 0.90
                : compact.containsMouse
                    ? 1.08
                    : 1.0

            Behavior on scale {
                NumberAnimation {
                    duration: 130
                    easing.type: Easing.OutCubic
                }
            }
        }

        Rectangle {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter:
                parent.horizontalCenter

            width: root.expanded ? 18 : 0
            height: 2

            radius: 1
            color: root.accent

            Behavior on width {
                NumberAnimation {
                    duration: 150
                    easing.type: Easing.OutCubic
                }
            }
        }
    }

    fullRepresentation: Rectangle {
        id: popup

        Layout.minimumWidth: 270
        Layout.preferredWidth: 290
        Layout.maximumWidth: 370

        Layout.minimumHeight: 418
        Layout.preferredHeight: 428
        Layout.maximumHeight: 500

        color: root.bgColor

        radius: 14

        border.width: 1
        border.color: root.borderColor

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 14

            spacing: 6

            // Header

            RowLayout {
                Layout.fillWidth: true
                Layout.preferredHeight: 48

                spacing: 12

                Image {
                    Layout.preferredWidth: 39
                    Layout.preferredHeight: 39

                    source: "../images/terminal-hub.svg"

                    fillMode: Image.PreserveAspectFit

                    smooth: true
                    mipmap: true
                }

                ColumnLayout {
                    Layout.fillWidth: true

                    spacing: 3

                    Text {
                        text: "TERMINAL HUB"

                        color: root.textColor

                        font.family: "Google Sans"
                        font.pixelSize: 17
                        font.weight: Font.Bold
                        font.letterSpacing: 1
                    }

                    Text {
                        text: "IR-MB // RED PROTOCOL"

                        color: root.crimson

                        font.family: "Monospace"
                        font.pixelSize: 10
                        font.letterSpacing: 0.5
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 1

                color: root.borderColor
            }

            // Terminal list

            Repeater {
                model: root.terminals

                delegate: Rectangle {
                    id: entry

                    required property var modelData
                    required property int index

                    readonly property bool available:
                        root.isInstalled(entry.modelData.desktop)

                    Layout.fillWidth: true
                    Layout.preferredHeight: 45
                    Layout.minimumHeight: 43

                    radius: 8

                    color: entryMouse.containsMouse
                        ? root.hoverColor
                        : root.surfaceColor

                    border.width: 1

                    border.color: entryMouse.containsMouse
                        ? (entry.available ? "#285461" : "#6B4F32")
                        : "transparent"

                    opacity: entry.available
                        ? 1.0
                        : entryMouse.containsMouse
                            ? 1.0
                            : 0.72

                    Behavior on color {
                        ColorAnimation {
                            duration: 120
                        }
                    }

                    Behavior on border.color {
                        ColorAnimation {
                            duration: 120
                        }
                    }

                    Behavior on opacity {
                        NumberAnimation {
                            duration: 120
                        }
                    }

                    Rectangle {
                        anchors.left: parent.left
                        anchors.leftMargin: 1
                        anchors.verticalCenter:
                            parent.verticalCenter

                        width: 3

                        height: entryMouse.containsMouse
                            ? 26
                            : 12

                        radius: 2

                        color: entry.available
                            ? entry.modelData.color
                            : root.amber

                        opacity: entryMouse.containsMouse
                            ? 1.0
                            : 0.45

                        Behavior on height {
                            NumberAnimation {
                                duration: 140
                                easing.type: Easing.OutCubic
                            }
                        }

                        Behavior on opacity {
                            NumberAnimation {
                                duration: 100
                            }
                        }
                    }

                    RowLayout {
                        anchors.fill: parent

                        anchors.leftMargin: 14
                        anchors.rightMargin: 14

                        spacing: 12

                        Kirigami.Icon {
                            Layout.preferredWidth: 25
                            Layout.preferredHeight: 25

                            source: entry.modelData.iconName

                            fallback: "utilities-terminal"

                            scale: entryMouse.containsMouse
                                ? 1.08
                                : 1.0

                            Behavior on scale {
                                NumberAnimation {
                                    duration: 120
                                }
                            }
                        }

                        Text {
                            Layout.fillWidth: true

                            text: entry.modelData.name

                            color: entryMouse.containsMouse
                                ? (entry.available ? root.accent : root.amber)
                                : root.textColor

                            font.family: "Google Sans"
                            font.pixelSize: 15
                            font.weight: Font.Medium

                            Behavior on color {
                                ColorAnimation {
                                    duration: 120
                                }
                            }
                        }

                        Rectangle {
                            visible: !entry.available

                            Layout.preferredHeight: 18
                            implicitWidth: installLabel.implicitWidth + 10

                            radius: 4

                            color: "#2A2014"
                            border.width: 1
                            border.color: root.amber

                            Text {
                                id: installLabel
                                anchors.centerIn: parent

                                text: "INSTALL"

                                color: root.amber

                                font.family: "Monospace"
                                font.pixelSize: 9
                                font.weight: Font.Bold
                                font.letterSpacing: 0.4
                            }
                        }

                        Text {
                            visible: entry.available

                            text: entry.index === 0
                                ? "★"
                                : entry.modelData.number

                            color: entry.index === 0
                                ? root.crimson
                                : entryMouse.containsMouse
                                    ? root.accent
                                    : root.mutedColor

                            font.family: "Monospace"
                            font.pixelSize:
                                entry.index === 0 ? 16 : 11
                        }
                    }

                    MouseArea {
                        id: entryMouse

                        anchors.fill: parent

                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor

                        onClicked: {
                            root.launchTerminal(
                                entry.modelData.desktop
                            )
                        }
                    }
                }
            }

            // Footer separator

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 1

                color: root.borderColor
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.preferredHeight: 22

                spacing: 7

                Rectangle {
                    Layout.preferredWidth: 6
                    Layout.preferredHeight: 6

                    radius: 3

                    color: root.readyCount === root.terminals.length
                        ? root.green
                        : root.amber
                }

                Text {
                    text: root.readyCount + "/" + root.terminals.length + " READY"

                    color: root.mutedColor

                    font.family: "Monospace"
                    font.pixelSize: 10
                    font.letterSpacing: 0.5
                }

                Item {
                    Layout.fillWidth: true
                }

                Text {
                    text: "ARCH LINUX"

                    color: root.accent

                    font.family: "Monospace"
                    font.pixelSize: 10
                }
            }
        }
    }
}
