import QtQuick.Controls 2
import QtQuick.Dialogs
import org.kde.kirigami 2.20 as Kirigami
import org.kde.plasma.plasmoid 2.0
import QtQuick 2.15
import QtQuick.Layouts 1.15
import org.kde.plasma.private.kicker 0.1 as Kicker


ColumnLayout {
    Layout.fillWidth: true

    ListModel {
        id: cfg_Launchers
    }

    Kicker.RootModel {
        id: rootModel
        Component.onCompleted: {
            favoritesModel.initForClient("org.kde.plasma.kicker.favorites.instance-" + Plasmoid.id)
        }
    }

    Repeater {
        model: rootModel.favoritesModel

        GridLayout {
            columns: 2
            columnSpacing: 8
            rowSpacing: 6
            Layout.leftMargin: formAlignment
            Layout.rightMargin: formAlignment
            Image {
                source: model.icon   // role from the model
                width: 24
                height: 24
            }
            Label {
                Layout.fillWidth: true
                text: model.display
            }
            Label {
                Layout.fillWidth: true
                text: "URL"
            }
            Label {
                Layout.fillWidth: true
                text: model.url
            }
            Image {
                source: model.url     // KDE icon name (or path)
                fillMode: Image.PreserveAspectFit
            }
            Kirigami.Icon {
              id: icon
              implicitWidth: Kirigami.Units.iconSizes.medium
              implicitHeight: implicitWidth
              Layout.alignment: Qt.AlignLeft | Qt.AlignVCenter

              source: model.decoration // || root.icon.name || root.icon.source
            }


            Button {
                text: "Dev"
                onClicked: {
                    console.log((Object.keys(model)))
                    console.log(model.decoration)
                }

                Item {
                    Plasmoid.icon: model.decoration
                }
            }

        }
    }

    Button {
        text: "Dev"
        onClicked: {
            rootModel.favoritesModel.refresh()
            console.log(rootModel.favoritesModel)
        }
    }

    FileDialog {
        id: fileDialog
        title: "Select Launcher File"
        nameFilters: []
        onAccepted: {
            cfg_Launchers.append({ file: fileDialog.selectedFile })
        }
    }

    GridLayout {
        Layout.fillWidth: true
        columns: 2
        columnSpacing: 10
        rowSpacing: 6
        Layout.leftMargin: formAlignment
        Layout.rightMargin: formAlignment

        Label {
            text: "Launchers:"
            font.bold: true
        }
        Button {
            text: "Add Launcher"
            Layout.alignment: Qt.AlignRight
            onClicked: fileDialog.open()
        }


    }

    // Divider
    Rectangle {
        Layout.fillWidth: true
        height: 1
        color: "#444"
        opacity: 0.4
        Layout.leftMargin: formAlignment
        Layout.rightMargin: formAlignment
    }

    // Table body
    Repeater {
        model: cfg_Launchers

        GridLayout {
            columns: 2
            columnSpacing: 8
            rowSpacing: 6
            Layout.leftMargin: formAlignment
            Layout.rightMargin: formAlignment

            Kirigami.Icon {
                width: 48
                height: 48
                source: model.file
            }


            Label {
                Layout.fillWidth: true
                elide: Text.ElideMiddle
                text: model.file
            }

            Button {
                text: "Remove"
                onClicked: cfg_Launchers.remove(index)
            }
        }
    }

    Item {
        Layout.fillHeight: true
    }
}
