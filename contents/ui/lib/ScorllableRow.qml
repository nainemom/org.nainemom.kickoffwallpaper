import QtQuick 2.12
import QtQuick.Controls 2
import QtQuick.Layouts 1.15


ScrollView {
  id: scroll

  default property alias content: row.data
  Layout.fillWidth: true
  clip: true

  ScrollBar.horizontal.policy: ScrollBar.AlwaysOff

  focus: false
  focusPolicy: Qt.NoFocus
  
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

