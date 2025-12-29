import QtQuick 2.12
import QtQuick.Controls 2.5
import QtQuick.Layouts 1.15
import QtQuick.Dialogs
import org.kde.kirigami 2.4 as Kirigami


Kirigami.FormLayout {
  id: page
  property alias cfg_Wallpaper: wallpaperSelectDialog.selectedFile

  FileDialog {
    id: wallpaperSelectDialog
    title: "Select Wallpaper File"
    nameFilters: []
  }

  Button {
    text: "Select"
    onClicked: wallpaperSelectDialog.open()
    Kirigami.FormData.label: "Wallpaper:"
    Layout.leftMargin: formAlignment
  }

  // Label {
  //   text: cfg_Wallpaper.toString()
  //   elide: Text.ElideLeft
  //   Layout.maximumWidth: 250
    
  // }

  // RowLayout {
  //   Layout.leftMargin: formAlignment
  //   Layout.rightMargin: formAlignment



  //   Label {
  //     text: cfg_Wallpaper.toString()
  //     Layout.fillWidth: true
  //     Layout.minimumWidth: 300
  //     elide: Text.ElideLeft
  //   }
  // }


  // Image {
  //   Layout.leftMargin: formAlignment
  //   source: cfg_Wallpaper
  //   height: 150
  // }

  // Item {
  //   Layout.fillHeight: true
  // }
}
