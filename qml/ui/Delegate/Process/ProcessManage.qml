import QtQuick
import QtQuick.Controls
import Delegate.Process
import Logic

Item {

    id: processManage
    //初始化流程业务
    ProcessLogic {
        id: processLogic
        Component.onCompleted: {

            //暂时先把所有数据加载（TODO：可以通过选择添加数据）
            processLogic.paramData.updateDataToJson()
        }
    }

    //初始化表业务
    ProcessTableLogic {
        id: processTableLogic
        innerProcessLogic: processLogic
        page: 0 //默认数据从第一个查
    }

    MqttLogic {
        id: mqttLogic
        innerProcessLogic: processLogic
        innerProcessTableLogic: processTableLogic
    }

    Loader {
        id: pageLoader
        anchors.fill: processManage
        sourceComponent: processTable
    }

    //初始化组件
    //编辑器页面
    Component {
        id: processEdit
        Process {}
    }

    //表页面
    Component {
        id: processTable
        ProcessTable {}
    }

    //初始化化加载main界面
    Component.onCompleted: {
        //绑定状态
        processLogic.runStats = Qt.binding(function () {
            return mqttLogic.running
        })
    }
}

/*##^##
Designer {
    D{i:0;autoSize:true;height:480;width:640}
}
##^##*/

