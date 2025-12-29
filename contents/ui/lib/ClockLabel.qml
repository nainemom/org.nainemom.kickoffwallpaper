import QtQuick
import QtQuick.Controls

Label {
  property string format: "hh:mm"
  id: time
  text: getTime()

  function getTime() {
    return Qt.formatTime(new Date(), format);
  }

  Timer {
    interval: 1000
    running: true
    repeat: true
    onTriggered: time.text = parent.getTime()
  }
}
