import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 6.2
import HcsciStyle
import "./Form"

StrategyViewForm {
    id: root
    width: 1920
    height: 1080

    StackLayout {
        parent: content
        currentIndex: strategyTab.strategyBar.currentIndex
        anchors.fill: parent

        MoveLiquidStrategyTables {}
        LiquidSeparationStrategy {}
        Item {}
        Item {}
        ShakeStrategyTables {}
    }

    Component.onCompleted: root.forceActiveFocus()
}
