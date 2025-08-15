import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 6.2
import HcsciStyle

Item {
    width: 1920
    height: 1080

    property alias strategyBar: strategyBar
    property int _fontSize: 13

    TabBar {
        id: strategyBar
        anchors.fill: parent

        TabButton {
            text: qsTr("移液策略")
            font.pointSize: _fontSize
        }

        TabButton {
            text: qsTr("分液策略")
            font.pointSize: _fontSize
        }

        TabButton {
            text: qsTr("磁棒吸磁策略")
            font.pointSize: _fontSize
        }

        TabButton {
            text: qsTr("磁环吸磁策略")
            font.pointSize: _fontSize
        }

        TabButton {
            text: qsTr("震荡策略")
            font.pointSize: _fontSize
        }
    }
}
