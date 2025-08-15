import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 6.2

//组合按钮的界面
Item {
    height: 480
    width: 648

    property alias combine: combine

    ColumnLayout {
        id: columnSLayout
        anchors.fill: parent
        spacing: 1
        //标题栏
        Rectangle {
            id: header
            Layout.fillWidth: true
            height: 35
            Layout.alignment: Qt.AlignTop
            border.width: 1
            Text {
                text: qsTr("组合动作")
                anchors.verticalCenter: parent.verticalCenter
                font.pointSize: 12
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }

        GridView {
            id: combine
            clip: true
            Layout.fillWidth: true
            Layout.fillHeight: true
            cellHeight: 45
            cellWidth: 95
        }
    }
}
