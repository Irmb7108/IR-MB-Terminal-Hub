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

    readonly property color textColor: "#DCE6EA"
    readonly property color mutedColor: "#829BA6"

    readonly property var terminals: [
        {
            name: "Alacritty",
            desktop: "Alacritty.desktop",
            iconName: "Alacritty",
            number: "01",
            color: "#FF5263"
        },
        {
            name: "Ghostty",
            desktop: "com.mitchellh.ghostty.desktop",
            iconName: "com.mitchellh.ghostty",
            number: "02",
            color: "#78B7FF"
        },
        {
            name: "Kitty",
            desktop: "kitty.desktop",
            iconName: "kitty",
            number: "03",
            color: "#FFB773"
        },
        {
            name: "WezTerm",
            desktop: "org.wezfurlong.wezterm.desktop",
            iconName: "org.wezfurlong.wezterm",
            number: "04",
            color: "#BD93F9"
        },
        {
            name: "Konsole",
            desktop: "org.kde.konsole.desktop",
            iconName: "utilities-terminal",
            number: "05",
            color: "#25D8DF"
        },
        {
            name: "Foot",
            desktop: "foot.desktop",
            iconName: "foot",
            number: "06",
            color: "#39E6A1"
        }
    ]

    // IR-MB Terminal Hub — Launcher V1.1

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

    readonly property var terminalCommands: ({
        "Alacritty.desktop":
            "/usr/bin/alacritty",

        "com.mitchellh.ghostty.desktop":
            "/usr/bin/ghostty",

        "kitty.desktop":
            "/usr/bin/kitty",

        "org.wezfurlong.wezterm.desktop":
            "/usr/bin/wezterm",

        "org.kde.konsole.desktop":
            "/usr/bin/konsole",

        "foot.desktop":
            "/usr/bin/foot"
    })

    function launchTerminal(desktopId) {
        const binary = terminalCommands[desktopId]

        if (typeof binary !== "string") {
            console.error(
                "IR-MB: Unknown terminal:",
                desktopId
            )
            return
        }

        const command =
            "/usr/bin/systemd-run --user --collect --quiet -- "
            + binary

        console.log("IR-MB: Launching", binary)

        executable.connectSource(command)

        root.expanded = false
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

                    Layout.fillWidth: true
                    Layout.preferredHeight: 45
                    Layout.minimumHeight: 43

                    radius: 8

                    color: entryMouse.containsMouse
                        ? root.hoverColor
                        : root.surfaceColor

                    border.width: 1

                    border.color: entryMouse.containsMouse
                        ? "#285461"
                        : "transparent"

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

                        color: entry.modelData.color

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
                                ? root.accent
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

                        Text {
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

                    color: root.green
                }

                Text {
                    text: "06 TERMINALS"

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
