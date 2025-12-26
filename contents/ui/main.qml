import QtQuick 2.12
// import QtQuick.Controls 2
import QtQuick.Layouts 1.15
import org.kde.plasma.plasmoid 2.0
import "lib" as Lib

WallpaperItem {
    id: root
    property string wallpaper: root.configuration.Wallpaper


    Component.onCompleted: {
      settingsButton.forceActiveFocus()
    }

    Image {
      source: wallpaper
      anchors.fill: parent
    }

    Lib.Command {
        id: command
    }

    Lib.FavoriteApps {
      id: favoriteApps
    }

    Lib.Columns {
      Lib.NormalRow {
          id: statusBar

          Lib.User {
            text: "Hello " + this.user.fullName
            font.pixelSize: 32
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
              KeyNavigation.down: apps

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
              KeyNavigation.down: apps

              onClicked: {
                command.exec("qdbus6 org.kde.LogoutPrompt /LogoutPrompt promptAll");
              }
          }

          Lib.Clock {
            font.pixelSize: 22
          }
      }


      Lib.ScorllableRow {
        id: apps

        onFocusChanged: {
          if (focus)
            repeater.itemAt(0).forceActiveFocus()
        }
        
        Repeater {
          id: repeater
          model: favoriteApps.data

          Lib.Button {
            id: appButton

            size: "lg"
            iconSource: model.decoration
            label: model.compactName
            fab: false

            KeyNavigation.up: settingsButton
            KeyNavigation.right: repeater.itemAt(index + 1)
            KeyNavigation.left: repeater.itemAt(index - 1)

            onActiveFocusChanged: {
              apps.scrollTo(this.x - (apps.width / 2) + (this.width / 2))
            }

            onClicked: {
              favoriteApps.data.trigger(index, null, null)
            }
          }
        }
      }

      Item {
          Layout.fillHeight: true
      }

    }
}
