import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 6.2
import HcsciStyle
import DataTable
import Model
import "./Form"

Flickable {
    id: root
    width: 1920
    height: 1080
    contentHeight: column.height
    clip: true

    boundsMovement: Flickable.StopAtBounds
    boundsBehavior: Flickable.DragAndOvershootBounds

    ScrollBar.vertical: ScrollBar {
        policy: root.contentHeight == root.height ? ScrollBar.AsNeeded : ScrollBar.AlwaysOn
    }
    property int _labelHeight: 40
    property var shakeHeaderData: ["振荡策略ID", "振荡模式", "振荡频率", "振荡时长", "是否加热", "加热温度", "方案", "加热时长"]

    ShakerConfigStruct {
        id: shakerConfigStruct
    }

    Column {

        id: column
        spacing: 20
        anchors.centerIn: parent
        width: parent.width - 60
        height: Math.max(root.height, shakeDataTableView.height)

        ShakeDataTableViewComponent {
            id: shakeDataTableView
            width: parent.width
            height: root.height / 2
            headerList: shakeHeaderData
            strategyModel: StrategyModel {
                id: shaker
                type: StrategyModel.shaker
            }
            contentList: shakerConfigStruct.ShakerConfigList
            cusDialog: mainWarnDialog
        }
    }
}
