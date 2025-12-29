import QtQuick 2.12
import QtQuick.Controls 2
import QtQuick.Layouts 1.15


ScrollView {
  id: scroll
  default property alias content: row.data
  clip: true
  focus: false
  focusPolicy: Qt.NoFocus
  Layout.fillWidth: true
  ScrollBar.horizontal.policy: ScrollBar.AsNeeded
  ScrollBar.horizontal.interactive: false
  
  function scrollTo(x) {
    const maxScroll = scroll.contentWidth - scroll.width;
    const minScroll = 0;
    scrollAnim.to = Math.max(Math.min(x, maxScroll), minScroll);
    scrollAnim.restart();
  }
  
  NumberAnimation {
      id: scrollAnim
      target: scroll.contentItem
      property: "contentX"
      duration: 150
      easing.type: Easing.InOutQuad
  }

  RowLayout {
    id: row
    spacing: 16
  }
}

