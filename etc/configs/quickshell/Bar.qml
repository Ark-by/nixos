import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland

Variants {
    model: Quickshell.screens
    PanelWindow {
        required property var modelData
        screen: modelData
        anchors { top: true; left: true; right: true }
        implicitHeight: 36
        color: Qt.alpha(Theme.bg, 0.7)
        WlrLayershell.namespace: "qs-bar"
        WlrLayershell.layer: WlrLayer.Top
        exclusionMode: ExclusionMode.Auto

        SystemClock { id: clock; precision: SystemClock.Minutes }

        // ---------------- ЛЕВАЯ ГРУППА ----------------
        RowLayout {
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.verticalCenter: parent.verticalCenter
            spacing: 12

            Repeater {
                model: Hyprland.workspaces.values
                Rectangle {
                    required property var modelData
                    implicitWidth: 26; implicitHeight: 22; radius: 6
                    color: modelData.focused ? Theme.accent : Theme.surface
                    Text {
                        anchors.centerIn: parent
                        text: modelData.id
                        color: modelData.focused ? Theme.bg : Theme.accent
                        font.bold: true
                    }
                    MouseArea { anchors.fill: parent; onClicked: modelData.activate() }
                }
            }

            IconButton {                      // меню приложений (логотип Arch)
                text: "\uf303"
                tooltip: "Menu"
                baseColor: Theme.accent
                hoverColor: Theme.fg
                onClicked: UiState.toggle("launcher")
            }

            IconButton {                      // Приложение (Kitty)
                text: "\ue795"
                tooltip: "Kitty"
                font.pixelSize: 24
                baseColor: Theme.accent
                hoverColor: Theme.fg
                onClicked: Quickshell.execDetached(["sh", "-c", "kitty"])
            }

            IconButton {                      // Приложение (Yazi)
                text: "\uf4d3"
                tooltip: "Yazi"
                baseColor: Theme.accent
                hoverColor: Theme.fg
                onClicked: Quickshell.execDetached(["sh", "-c", "kitty -e yazi"])
            }

            IconButton {                      // Приложение (Firefox)
                text: "\udb80\ude39"
                tooltip: "Firefox"
                baseColor: Theme.accent
                hoverColor: Theme.fg
                onClicked: Quickshell.execDetached(["sh", "-c", "hyprctl dispatch focuswindow 'class:^(firefox)$' >/dev/null; " + "hyprctl activewindow -j | grep -q '\"class\": \"firefox\"' || firefox"])
            }
        }

        // ---------------- ЦЕНТР: ДАТА И ВРЕМЯ ----------------
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            text: Qt.locale("ru_RU").toString(clock.date, "dddd d MMMM  HH:mm").replace(/(^|\s)(\S)/g, (m, a, b) => a + b.toUpperCase())
            color: Theme.accent
            font.pixelSize: 14
            font.bold: true
        }

        // ---------------- ПРАВАЯ ГРУППА ----------------
        RowLayout {
            anchors.right: parent.right
            anchors.rightMargin: 12
            anchors.verticalCenter: parent.verticalCenter
            spacing: 12

            IconButton {                      // горячие клавиши (клавиатура)
                text: "\uf11c"
                tooltip: "HotKeys"
                baseColor: Theme.accent
                hoverColor: Theme.fg
                onClicked: UiState.toggle("shortcuts")
            }
            IconButton {                      // настройки: темы и обои
                text: "\uf013"
                tooltip: "Settings"
                baseColor: Theme.accent
                hoverColor: Theme.fg
                onClicked: UiState.toggle("settings")
            }
            IconButton {                      // раскладка клавиатуры
                text: KbLayout.code
                tooltip: "Keyboard Layout"
                font.pixelSize: 16
                font.bold: true
                baseColor: Theme.accent
                hoverColor: Theme.fg
                onClicked: Quickshell.execDetached(["hyprctl", "switchxkblayout", "all", "next"])
            }
            IconButton {                      // питание
                text: "\uf011"
                tooltip: "Power Menu"
                hoverColor: Theme.error
                onClicked: UiState.toggle("power")
            }
        }
    }
}
