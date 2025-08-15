import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick.Layouts 6.2
import HcsciStyle 1.0

//动作按钮的界面
Item {

    height: 480
    property alias context: context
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
                text: qsTr("动作")
                anchors.verticalCenter: parent.verticalCenter
                font.pointSize: 12
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }

        GridView {
            id: context
            clip: true
            Layout.fillWidth: true
            Layout.fillHeight: true
            cellHeight: 45
            cellWidth: 95
        }
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:0.5}
}
##^##*/

