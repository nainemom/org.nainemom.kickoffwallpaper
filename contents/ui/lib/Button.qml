import QtQuick 2.12
import QtQuick.Controls 2
import QtQuick.Layouts 1.15
import org.kde.kirigami 2.20 as Kirigami
import org.kde.plasma.core 2.0 as PlasmaCore

Button {
    id: button

    property string label
    property string iconSource
    property string size: "lg"
    property bool fab: false

    implicitHeight: size === "lg" ? 192 : 48
    implicitWidth: fab ? implicitHeight : (size === "lg" ? content.implicitWidth + 128 : 48)
    
    clip: true

    focus: true
    activeFocusOnTab: true
    Keys.onPressed: function(event) {
      if (event.key === Qt.Key_Return ||
        event.key === Qt.Key_Enter ||
        event.key === Qt.Key_Space) {
        event.accepted = true;
        clicked()
      }
    }

    background: Rectangle {
      anchors.fill: button
      radius: button.size === "lg" ? 16 : 12
      color: Qt.rgba(PlasmaCore.Theme.backgroundColor.r, PlasmaCore.Theme.backgroundColor.g, PlasmaCore.Theme.backgroundColor.b, button.activeFocus ? 0.6 : 0.4)
      border.color: button.activeFocus ? PlasmaCore.Theme.highlightColor : "transparent"
      border.width: button.size === "lg" ? 3 : 2

      Behavior on border.color { ColorAnimation { duration: 75; easing.type: Easing.Linear } }
    }


    ColumnLayout {
        id: content
        spacing: 4
        anchors.centerIn: parent

        Kirigami.Icon {
            id: icon
            implicitWidth: button.size === "lg" ? 80 : 28
            implicitHeight: implicitWidth
            animated: button.activeFocus
            source: button.iconSource
            Layout.alignment: Qt.AlignCenter
        }

        Label {
            visible: !button.fab
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            text: button.label
            font.pixelSize: 24
        }
    }
}
