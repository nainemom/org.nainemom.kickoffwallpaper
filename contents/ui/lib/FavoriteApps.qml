import QtQuick
import QtQuick.Controls 2
import org.kde.plasma.plasmoid
import org.kde.plasma.private.kicker as Kicker

Item {
  property alias data: rootModel.favoritesModel

  Kicker.RootModel {
    id: rootModel

    Component.onCompleted: {
      favoritesModel.initForClient("org.kde.plasma.kicker.favorites.instance-" + Plasmoid.id)
    }
  }

}
