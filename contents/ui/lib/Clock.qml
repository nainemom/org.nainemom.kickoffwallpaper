import QtQuick
import QtQuick.Controls

Label {
  property string format: "hh:mm"

  function getTime() {
    return Qt.formatTime(new Date(), format);
  }

  id: time
  text: getTime()

  Timer {
    interval: 1000
    running: true
    repeat: true
    onTriggered: time.text = parent.getTime()
  }
}
