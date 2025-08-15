import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 6.2

//分支按钮的界面
Item {
    height: 480
    width: 648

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
                text: qsTr("分支、节点")
                anchors.verticalCenter: parent.verticalCenter
                font.pointSize: 12
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            border.width: 1
            GridLayout {
                id: context
                anchors.fill: parent
                rows: 5
            }
        }
    }
}
