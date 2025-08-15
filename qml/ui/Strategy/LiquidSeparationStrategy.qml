import QtQuick
import QtQuick.Controls
import QtQuick.Layouts 6.2
import HcsciStyle
import DataTable
import Model
import "./Form"

Flickable {
    id: moveLiquidStrategyTables

    clip: true

    contentHeight: column.height

    boundsMovement: Flickable.StopAtBounds
    boundsBehavior: Flickable.DragAndOvershootBounds

    ScrollBar.vertical: ScrollBar {
        policy: moveLiquidStrategyTables.contentHeight == moveLiquidStrategyTables.height ? ScrollBar.AsNeeded : ScrollBar.AlwaysOn
    }

    property int _labelHeight: 40
    property var materialKBHeaderData: ["补偿策略", "K值", "B值"]

    //初始化三个状态
    MaterialKBStruct {
        id: materialKBStruct
    }

    Column {

        id: column
        anchors.centerIn: parent
        width: parent.width - 60

        DataTableViewComponent {
            id: aspriteListView
            width: parent.width
            height: moveLiquidStrategyTables.height / 2
            headerList: materialKBHeaderData
            strategyModel: StrategyModel {
                id: materialKB
                type: StrategyModel.MaterialKB
            }
            contentList: materialKBStruct.materialKBList
            cusDialog: mainWarnDialog
        }
    }
}
