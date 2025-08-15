import QtQuick 2.15
import QtQuick.Controls 2.15
import Logic

Item {
    id: strategyManage

    Loader {
        id: pageLoader
        anchors.fill: strategyManage
        sourceComponent: strategyComponent
    }

    Component {
        id: strategyComponent
        StrategyView {}
    }
}
