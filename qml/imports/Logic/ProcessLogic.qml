import QtQuick
import QtQuick.Controls
import Backend
import Struct
import CustomType

ProcessLogicObject {
    id: processLogicObject


    /***********************************
    **             信号                **
    ***********************************/

    //添加节点
    signal addNode(string name, string type)

    //节点中data数据发送变化
    signal nodeDataChanged

    //停止闪烁
    signal stopFlashing
    //开始闪烁
    signal flashing(string name)


    /***********************************
    **             属性                **
    ***********************************/
    //临时的
    property var temporarynNode: {
        "e_name": "",
        "type": -1
    }

    //流程视图中的listmodel
    property ListModel processModel: ListModel {}

    //流程视图
    property ListView processView

    //数据data的Listmodel数据
    property ListModel nodeDataModel: ListModel {
        //启动动态角色会慢4-6x倍
        dynamicRoles: true
    }

    //控制台视图中的listmodel
    property ListModel consoleModel: ListModel {}

    //用于Mqtt
    property GatherMessageStruct gatherMessage: GatherMessageStruct {}

    //运行状态
    property bool runStats

    //model中当前点击的索引
    property var currentNodeIndex: {
        "deep": 0,
        "prevIndex": -1,
        "currentIndex": -1
    }

    //储存上一点击节点信息
    property var lastNodeIndex: {

    }

    //闪烁节点
    property var flashingNodeIndex: {
        "deep": 0,
        "prevIndex": -1,
        "currentIndex": -1
    }

    //将节点添加重置到添加主节点结尾
    property var selectedNodeList: []

    //添加节点给主节点末尾
    property bool addNodeToMain: true

    //是否聚焦最后
    property bool isFocusEnd: false

    //开始清除(作用是减轻右侧数据异步加载有些数据还未加载被销毁的错误)
    property bool clearNodeDataModeling: false

    //是否是查看流程视图
    property bool isViewProcess: false

    //手动输入的参数配置
    property var manualParameterList: []


    /***********************************
    **             函数               **
    ***********************************/


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-01
     * @Creator          Nueck
     * @FuncPurpose      显示流程右侧数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function displayData(data, name, type) {

        //获取后端节点显示数据
        var json = processLogic.getDataViewListJson(data, name, type)
        nodeDataModel.clear()
        nodeDataModel.append(json)
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-06
     * @Creator          Nueck
     * @FuncPurpose      增加添加节点函数
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function addNodeToPrecss(name, type) {

        //如果不运行
        if (!runStats) {

            if (processLogic.selectedNodeList.length === 0 && processLogic.addNodeToMain) {

                //获取节点数据
                var json = processLogic.getProcessJson(name, type)
                processLogic.processModel.append(json)
                //聚集最后
                processLogic.isFocusEnd = true
            } else {
                addNode(name, type)
            }
        }
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-05
     * @Creator          Nueck
     * @FuncPurpose      重置当前节点索引和显示
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function resetCurrentNodeIndex() {
        var index = {
            "deep": 0,
            "prevIndex": -1,
            "currentIndex": -1
        }
        currentNodeIndex = index

        //可添加节点到最后一位
        processLogic.addNodeToMain = true

        //将节点添加重置到添加主节点结尾
        selectedNodeList = []

        //清除nodeData数据
        nodeDataModel.clear()
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-09
     * @Creator          Nueck
     * @FuncPurpose      流程数据转json
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function processModelToJson() {

        //主线
        var list = []

        //将ListModel中的data转换成list
        for (var i = 0; i < processModel.count; ++i) {
            var e = processModel.get(i)
            list.push(JSON.parse(JSON.stringify(e)))
        }

        //保存文件
        return list
    }


    /*-----------------------------------------------------------------
         * @FuncName
         * @CreatTime        2022-11-24
         * @Creator          Nueck
         * @FuncPurpose      流程数据显示中的数据在修改时候的更改更新
         * @InputParam       无
         * @OutputParam      无
         * @Return           无
    ------------------------------------------------------------------*/
    function updateViewModifyData(name, contentData, ratio) {

        //如果当前节点小于0不对数据处理
        if (currentNodeIndex.currentIndex < 0)
            return

        if (name === undefined || contentData === undefined) {
            return
        }

        let data = judgmentType(contentData, ratio)

        switch (currentNodeIndex.deep) {
        case 0:

            var m_json = processModel.get(currentNodeIndex.currentIndex).data

            m_json[name] = data

            processModel.get(currentNodeIndex.currentIndex).data = m_json

            //            console.log(JSON.stringify(processModel.get(currentNodeIndex.currentIndex).data))
            break
        case 1:
            var m_json1 = processModel.get(currentNodeIndex.prevIndex).branch_data.get(
                        currentNodeIndex.currentIndex).data

            m_json1[name] = data

            processModel.get(currentNodeIndex.prevIndex).branch_data.get(currentNodeIndex.currentIndex).data = m_json1
            break
        }

        //发送数据变化信号
        nodeDataChanged()
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-28
     * @Creator          Nueck
     * @FuncPurpose      判断值的是否可以转换成数字
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function judgmentType(contentData, ratio) {
        let data

        //判断值是否是数字进行保存
        if ( contentData === "" || Number.isNaN(Number(contentData)) )
            data = contentData
        else {
            data = Number(contentData)

            //单位转换
            if (ratio > 0) {
                data = data * Math.pow(10, ratio)
            }
        }

        return data
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-28
     * @Creator          Nueck
     * @FuncPurpose      禁止运行的条件
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function prohibitionCondition() {
        return mqttLogic.running || processLogic.isViewProcess
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-06
     * @Creator          Nueck
     * @FuncPurpose      节点判断并且闪烁
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function flashNode(name) {}


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-09
     * @Creator          Nueck
     * @FuncPurpose      重置闪烁节点
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function resetFlashing() {
        stopFlashing()

        flashingNodeIndex["deep"] = 0
        flashingNodeIndex["prevIndex"] = -1
        flashingNodeIndex["currentIndex"] = -1
    }
}
