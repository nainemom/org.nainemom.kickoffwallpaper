import QtQuick 2.12
import QtQuick.Layouts 1.15


Rectangle {
  default property alias content: cols.data

  color: "transparent"
  anchors.fill: parent
  clip: true

  Rectangle {
    color: "transparent"
    anchors.fill: parent
    anchors.margins: 16
    clip: true

    ColumnLayout {
      id: cols
      anchors.fill: parent
      spacing: 32
      // Children
    }
  }
}
