import QtQuick 2.15
import Backend
import CustomType

MqttLogicObject {

    id: mqttLogicObject

    //存放ProcessLogic对象(作为访问processLogic的数据)
    property ProcessLogic innerProcessLogic

    //存放ProcessTableLogic对象(作为访问processTableLogic的数据)
    property ProcessTableLogic innerProcessTableLogic


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-10
     * @Creator          Nueck
     * @FuncPurpose      模拟运行
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function simulationRun() {
        if (innerProcessLogic.processModel.count == 0)
            return {
                "status": false,
                "desc": "流程为空"
            }

        //获取model数据
        var data = innerProcessLogic.processModelToJson()

        var obj = startRun(data, MqttLogicObject.Mock)

        return obj
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-10
     * @Creator          Nueck
     * @FuncPurpose      模拟运行
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function realRun() {
        if (innerProcessLogic.processModel.count == 0)
            return {
                "status": false,
                "desc": "流程为空"
            }

        //获取model数据
        var data = innerProcessLogic.processModelToJson()

        var obj = startRun(data, MqttLogicObject.Real)
        return obj
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-06
     * @Creator          Nueck
     * @FuncPurpose      停止运行
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function stopServiceRun() {
        //获取当前项目的id
        var id = innerProcessTableLogic.nowRowData["id"]

        console.log("发送的ID", id)

        mqttLogicObject.stopRun(id)
    }

    mqttClient.onMessages: function (data, type) {

        //如果是正常数据不做处理
        if (type === MqttClient.Normal) {
            innerProcessLogic.consoleModel.append(data)
            return
        }

        if (type === MqttClient.Error) {
            stopServiceRun()
        }

        if (type === MqttClient.Sub) {
            console.log(JSON.stringify(data))
        }
    }
}
