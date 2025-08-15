import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import HcsciStyle
import "./Form"

//组件窗口
//添加组件界面的样式
Rectangle {

    id: componentManage
    implicitWidth: 1920
    implicitHeight: 1080

    color: Constants.bodyBackground
    border.color: Constants.greyBorder

    signal closeAllButton

    property var consoleViewButton

    DetailsComponent {
        id: detailsView
        anchors.fill: parent
        visible: processLogic.isViewProcess
    }

    ColumnLayout {
        id: columLayout
        anchors.fill: parent
        visible: !processLogic.isViewProcess
        spacing: 1

        ActionView {
            Layout.fillWidth: true
            Layout.fillHeight: true
        }
        GroupView {
            Layout.fillWidth: true
            Layout.fillHeight: true
        }

        BranchView {
            Layout.fillWidth: true
            Layout.fillHeight: true
        }
    }
}

/*##^##
Designer {
    D{i:0;width:680}
}
##^##*/

