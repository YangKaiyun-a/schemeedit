import QtQuick 2.15
import QtQuick.Controls 2.15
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
    property var imbibingHeaderData: ["吸液策略", "前吸体积(uL)", "吸液补偿(uL)", "液面下等待时间(ms)", "离开液面高度(mm)", "离开液面速度(uL/s)", "回吸体积(uL)", "回吸速度(uL/s)"]
    property var sprayHeaderData: ["喷液策略", "回喷体积(uL)", "回喷速度(ul/s)", "喷液补偿(uL)", "液面下等待时间(ms)", "离开液面高度(mm)", "离开液面速度(uL/s)", "回吸体积(uL)", "回吸速度(uL/s)"]
    property var blowHeaderData: ["吹打策略", "前吸体积(uL)", "第一次吸液速度(uL/s)", "最后一次第一段喷液体积(uL)", "最后一次第一段喷液速度(uL/s)", "最后一次第二段喷液体积(uL)", "最后一次第二段喷液速度(uL/s)", "液面下等待时间(ms)", "离开液面高度(mm)", "离开液面速度(uL/s)", "回吸体积(uL)", "回吸速度(uL/s)"]

    //初始化三个状态
    LiquidMoveStruct {
        id: liquidMoveStruct
    }

    BlowingStirringStruct {
        id: blowingStirringStruct
    }

    Column {

        id: column
        anchors.centerIn: parent
        width: parent.width - 60

        DataTableViewComponent {
            id: aspriteListView
            width: parent.width
            height: moveLiquidStrategyTables.height / 2
            headerList: imbibingHeaderData
            strategyModel: StrategyModel {
                id: imbibing
                type: StrategyModel.Imbibing
            }
            contentList: liquidMoveStruct.imbibingParamList
            cusDialog: mainWarnDialog
        }

        DataTableViewComponent {
            id: jettingListView
            width: parent.width
            height: moveLiquidStrategyTables.height / 2
            headerList: sprayHeaderData
            strategyModel: StrategyModel {
                id: spray
                type: StrategyModel.Spray
            }
            contentList: liquidMoveStruct.sprayParamList
            cusDialog: mainWarnDialog
        }

        DataTableViewComponent {
            id: blowListView
            width: parent.width
            height: moveLiquidStrategyTables.height / 2
            headerList: blowHeaderData
            strategyModel: StrategyModel {
                id: blowing
                type: StrategyModel.Blowing
            }
            contentList: blowingStirringStruct.blowingParamList
            cusDialog: mainWarnDialog
        }
    }
}
