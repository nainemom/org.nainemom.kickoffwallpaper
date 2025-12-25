import QtQuick 2.12
import QtQuick.Controls 2
import org.kde.coreaddons 1.0 as KCoreAddons

Label {
  property alias user: user

  id: label
  text: user.fullName

  KCoreAddons.KUser {
    id: user
  }
  
}