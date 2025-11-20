import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Customized Check-Box")

    Rectangle{
        anchors.fill: parent
        color: "#D3D3D3"
    }

    Column {
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 80
        spacing: 20

        Row{
            id: checkBoxRow
            spacing: 10
            anchors.centerIn: parent
            Rectangle{
                width: 20
                height: 20
                color: "transparent"
                border.color: "green"

                Image {
                    id: checkMarkImage
                    anchors.fill: parent
                    source: "qrc:/qt-project.org/imports/QtQuick/Controls/Basic/images/check.png"
                    visible: false
                }

                MouseArea{
                    anchors.fill: parent
                    onClicked: checkMarkImage.visible = !checkMarkImage.visible
                }
            }

            Label{
                text: "Buy some cloths"
            }
        }

        Row{
            // anchors.centerIn: parent
            anchors.top: checkBoxRow.bottom
            anchors.left: checkBoxRow.left
            spacing: 2
            anchors.topMargin: 20

            Label{
                text: checkMarkImage.visible ? "<b>Done:</b>" : "<b>To be done:</b>"
            }
            Label{
                text: "Buy some cloths"
            }
        }
    }




    // CheckBox{
    //     Label{
    //         text: "hello tushar"
    //         color: "black"
    //     }

    //     width: 20
    //     height: 20
    // }

    // CheckBox {
    //     text: "Dark Mode"
    //     Material.accent: Material.Blue
    // }
}


