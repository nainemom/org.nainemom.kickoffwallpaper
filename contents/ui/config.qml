import QtQuick 2.12
import QtQuick.Controls 2.5 as QQC2
import QtQuick.Layouts 1.15
import QtQuick.Dialogs
import org.kde.kirigami 2.4 as Kirigami

ColumnLayout {
    id: page
    property alias cfg_Wallpaper: wallpaperSelectDialog.selectedFile


    FileDialog {
      id: wallpaperSelectDialog
      title: "Select Wallpaper File"
      nameFilters: []
      // onAccepted: {
      //   page.selectedWallpaper = fileDialog.selectedFile
      // }
    }

    QQC2.Button {
      Layout.leftMargin: formAlignment
      Layout.rightMargin: formAlignment
      // text: "Wallpaper"
      // Layout.fillWidth: true
      text: cfg_Wallpaper.toString().endsWith('/') ? "Select Wallpaper" : "Change Wallpaper"
      onClicked: wallpaperSelectDialog.open()
    }

    Image {
      Layout.leftMargin: formAlignment
      Layout.rightMargin: formAlignment
      source: cfg_Wallpaper
      height: 150
      width: 200
    }

    Item {
      Layout.fillHeight: true
    }


}
