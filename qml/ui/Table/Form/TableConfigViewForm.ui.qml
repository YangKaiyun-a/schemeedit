import QtQuick 2.15
import QtQuick.Controls.Universal

Item {
    property alias saveIcon: saveIcon
    property alias returnIcon: returnIcon
    implicitWidth: 680
    implicitHeight: 40

    Row {

        anchors.verticalCenter: parent.verticalCenter
        anchors.right: parent.right
        anchors.rightMargin: 10
        spacing: 20

        Button {
            id: saveIcon
            width: 60
            height: 40
            text: "保存"
            anchors.verticalCenter: parent.verticalCenter
        }

        Button {
            id: returnIcon
            width: 60
            height: 40
            text: "返回"
            anchors.verticalCenter: parent.verticalCenter
        }
    }
}
