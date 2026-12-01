import QtQuick
import Quickshell
import Quickshell.Wayland

// Кнопка-иконка: подсвечивается при наведении
Text {
    id: root
    signal clicked()
    property color baseColor: Theme.fg
    property color hoverColor: Theme.accent
    property string tooltip: ""          // ← название

    font.family: "JetBrainsMono Nerd Font"
    font.pixelSize: 18
    color: ma.containsMouse ? hoverColor : baseColor

    MouseArea {
        id: ma
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
    PopupWindow {
        anchor {
            item: root
            rect: Qt.rect(-12, root.height + 6, 0, 0)   // под иконкой
        }
        visible: ma.containsMouse && root.tooltip !== ""
        implicitWidth: tip.implicitWidth + 16
        implicitHeight: 24
        color: "transparent"

        Rectangle {
            anchors.fill: parent
            radius: 6
            color: Qt.alpha(Theme.bg, 0.95)
            border.color: Theme.border
            border.width: 1

            Text {
                id: tip
                anchors.centerIn: parent
                text: root.tooltip
                color: Theme.accent
                font.pixelSize: 11
            }
        }
    }
}
