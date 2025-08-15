import QtQuick
import QtQuick.Controls
import "./Form"

ConfigurationForm {

    property ParamDataView _componentData

    ListModel {
        id: cusComboBoxModel
    }

    function readMaual() {

        cusComboBoxModel.clear()

        let data = processLogic.manualParameterList

        for (var i in data) {
            var json = {}
            json["name"] = data[i].name
            json["value"] = data[i].value
            cusComboBoxModel.append(json)
        }
        //更新数据
        _componentData.refreshComBoxModel()
    }

    cusComboBox.model: cusComboBoxModel

    Component.onCompleted:()=>readMaual()

    //临时功能
    deletBtn.onClicked: {

        //用于删除手动输入的参数
        var _index = processLogic.manualParameterList.findIndex(function (element) {
            return element.name === cusComboBox.displayText
        })

        if (_index > -1) {
            cusComboBox.editText = ""
            processLogic.manualParameterList.splice(_index, 1)
            readMaual()
        }
    }

    addBtn.onClicked: {

        if (cusComboBox.editText === "")
            return

        //判断名称是否一样
        var _index = processLogic.manualParameterList.findIndex(function (element) {
            return element.name === cusComboBox.editText
        })



        if(_index>-1) {
            cusComboBox.editText = ""
            return
        }

        var json = {}
        json["index"] = -1
        json["deep"] = 0
        json["name"] = cusComboBox.editText
        json["value"] = cusComboBox.editText


        processLogic.manualParameterList.push(json)
        cusComboBox.editText = ""
        readMaual()
    }

    saveBtn.visible: !processLogic.isViewProcess

    connectionStatus.checked: mqttLogic.connectionStatus
    connectionStatus.onClicked: mqttLogic.reConnectToServer()

    //保存按钮
    saveBtn.onClicked: {

        if (processTableLogic.saveNowRowData())
            popupWindow("保存成功", "")
        else
            popupWindow("保存失败", "")
    }

    //返回按钮
    returnBtn.onClicked: {
        //返回信号
        if (mqttLogic.running) {
            popupWindow("正在运行中是否返回", "run")
            return
        }

        if (processLogic.isViewProcess) {
            returnMain()
            return
        }

        popupWindow("即将返回是否需要保存", "return")
    }

    //运行按钮
    runBtn.enabled: !mqttLogic.running && processLogic.openRealRun

    runBtn.onClicked: {

        var obj = mqttLogic.realRun()

        console.log(JSON.stringify(obj))
        if (obj !== "undefined") {
            if (!obj.status) {
                popupWindow(obj.desc, "")
            }

            //打开控制台面板
            consoleView.consoleTab.checked = true

            //这时候设置按钮状态
            runBtnBorder = true
            simulationBtnBorder = false
        }
    }

    //模拟按钮
    simulationBtn.enabled: !mqttLogic.running
    simulationBtn.onClicked: {

        var obj = mqttLogic.simulationRun()
        if (obj !== "undefined") {
            if (!obj.status) {
                popupWindow(obj.desc, "")
            }

            consoleView.consoleTab.checked = true
            //这时候设置按钮状态
            runBtnBorder = false
            simulationBtnBorder = true
        }
    }
}
