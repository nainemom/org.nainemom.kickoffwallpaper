import QtQuick 2.12
import QtQuick.Layouts 1.15
import org.kde.plasma.plasmoid 2.0
import "lib" as Lib

WallpaperItem {
  id: root
  Component.onCompleted: {
    favoriteAppsRow.forceActiveFocus()
  }

  Image {
    source: root.configuration.Wallpaper
    anchors.fill: parent
  }

  Lib.Command {
    id: command
  }

  Lib.Columns {
    Lib.NormalRow {
      id: headerRow
      onFocusChanged: if (focus) settingsButton.forceActiveFocus()

      Lib.UserLabel {
        text: "Hello " + this.user.fullName
        font.pixelSize: 36
      }

      Item {
        Layout.fillWidth: true
      }

      Lib.Button {
        id: settingsButton
        size: "sm"
        iconSource: "configure"
        fab: true
        KeyNavigation.right: logoutButton
        KeyNavigation.down: favoriteAppsRow
        onClicked: {
          command.exec("systemsettings");
        }
      }

      Lib.Button  {
        id: logoutButton
        size: "sm"
        iconSource: "system-shutdown"
        fab: true
        KeyNavigation.left: settingsButton
        KeyNavigation.down: favoriteAppsRow
        onClicked: command.exec("qdbus6 org.kde.LogoutPrompt /LogoutPrompt promptAll")
      }

      Lib.ClockLabel {
        font.pixelSize: 28
      }
    }

    Lib.ScorllableRow {
      id: favoriteAppsRow
      onFocusChanged: if (focus) favoriteAppsRepeater.itemAt(0).forceActiveFocus()
      
      Lib.FavoriteApps {
        id: favoriteApps
      }
      
      Repeater {
        id: favoriteAppsRepeater
        model: favoriteApps.data

        Lib.Button {
          size: "lg"
          iconSource: model.decoration
          label: model.compactName
          fab: false
          KeyNavigation.up: headerRow
          KeyNavigation.right: favoriteAppsRepeater.itemAt(index + 1)
          KeyNavigation.left: favoriteAppsRepeater.itemAt(index - 1)
          onActiveFocusChanged: favoriteAppsRow.scrollTo(this.x - (favoriteAppsRow.width / 2) + (this.width / 2))
          onClicked: favoriteApps.data.trigger(index, null, null)
        }
      }
    }

    Item {
      Layout.fillHeight: true
    }
  }
}
