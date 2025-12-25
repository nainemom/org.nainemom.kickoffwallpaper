import QtQuick 2.12
import QtQuick.Controls 2
import QtQuick.Layouts 1.15
import org.kde.kirigami 2.20 as Kirigami
import org.kde.plasma.core 2.0 as PlasmaCore

Button {
    id: button

    property string label
    property string iconSource

    implicitHeight: 320
    // width: a
    implicitWidth: content.implicitWidth + 128
    clip: true
    // implicitWidth: focus ? 224 : 128

    

    background: Rectangle {
        anchors.fill: button
        radius: 16           // rounded corners
        color: button.focus ? Qt.rgba(PlasmaCore.Theme.highlightColor.r, PlasmaCore.Theme.highlightColor.g, PlasmaCore.Theme.highlightColor.b, 0.3) : PlasmaCore.Theme.buttonBackgroundColor
        border.color: button.focus ? PlasmaCore.Theme.highlightColor : "transparent"
        border.width: 3

        Behavior on border.color { ColorAnimation { duration: 75; easing.type: Easing.Linear } }
    }


    ColumnLayout {
        id: content
        spacing: 16
        anchors.centerIn: parent

        Kirigami.Icon {
            id: icon
            implicitWidth: 96
            implicitHeight: implicitWidth
            animated: button.focus
            source: button.iconSource
            Layout.alignment: Qt.AlignCenter
            // anchors.centerIn: parent
        }

        Label {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            text: button.label
            font.pixelSize: 24
        }
    }
}
