import QtQuick 2.15

import QtQuick.Controls
import "./Form"

ConsoleViewForm {

    id: consoleView

    //布局

    //将listview放入布局中
    ListView {
        id: consoleListView
        clip: true
        parent: innerLayout
        anchors.fill: parent
        boundsMovement: Flickable.StopAtBounds
        boundsBehavior: Flickable.DragAndOvershootBounds
        model: processLogic.consoleModel

        ScrollBar.vertical: ScrollBar {
            active: true
            policy: ScrollBar.AlwaysOn
        }

        delegate: ContentText {}

        onCountChanged: {
            // 将 ListView 定位到最后一条数据
            consoleListView.positionViewAtEnd()
        }
    }

    component ContentText: Rectangle {

        color: "#ababab"
        width: consoleListView.width
        height: _text.height

        Text {
            id: _text
            width: parent.width

            Component.onCompleted: {

                var m_data = JSON.stringify(message)
                _text.text = m_data
            }
        }
    }

    //清理数据按钮
    consoleClean.onClicked: {
        processLogic.consoleModel.clear()
    }

    //停止按钮
    stopBtn.enabled: mqttLogic.running
    stopBtn.onClicked: mqttLogic.stopServiceRun()

    //接受按钮点击信号
    consoleTab.onCheckedChanged: {
        if (consoleTab.checked)
            SplitView.preferredHeight = 300 + consoleHeader.height + consoleColumn.spacing
        else
            SplitView.preferredHeight = consoleHeader.height + consoleColumn.spacing
    }
}
