import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 6.2

Item {

    id: root
    width: 1920
    height: 1080
    property alias content: content

    //tab
    property alias strategyTab: strategyTab

    ColumnLayout {
        id: colum
        anchors.fill: parent

        StrategyTabForm {
            id: strategyTab
            Layout.fillWidth: true
            Layout.minimumHeight: 50
            Layout.maximumHeight: 50
        }
        Item {
            id: content
            Layout.fillWidth: true
            Layout.fillHeight: true
        }
    }
}
