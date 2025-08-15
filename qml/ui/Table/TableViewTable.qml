import QtQuick
import QtQuick.Controls
import HcsciStyle

Item {

    property var buttonList: ["新建", "删除", "导入", "导出"]

    CusTableView {
        width: parent.width - 40
        height: parent.height * 6 / 7
        anchors.centerIn: parent
        _buttonList: buttonList
        tableHeaderData: tableLogic.tableHeadList
    }
}
