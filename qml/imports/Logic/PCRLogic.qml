import QtQuick 2.15
import Backend
import DataTable

PCRLogicObject {

    //是否是添加数据
    property bool isAdd: true

    //存放方案表的一下数据
    property var nowData: {
        "name": "",
        "desc": ""
    }

    //tableList顺序显示
    property var tableList: ["name", "desc"]

    //设置pcr数据来源
    property ListModel pcrListModel: ListModel {}
    property ListView mainListVew

    //设置表的model
    property ListModel tableModel: ListModel {}

    //点击时候阶段的index
    property int mainIndex: -1
    //内部步骤的index
    property int innerIndex: -1

    //热盖温度
    property string lidTemperature: ""
    //是否需要热盖选框
    property int checkBoxState: 0


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-16
     * @Creator          Nueck
     * @FuncPurpose      保存临时数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function saveTempData() {

        //如果含有两个则不添加
        if (checkList.length !== 1 || checkList < 0)
            return

        nowData["name"] = tableModel.get(checkList[0]).name
        nowData["desc"] = tableModel.get(checkList[0]).desc
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-16
     * @Creator          Nueck
     * @FuncPurpose      重置临时数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function resetTempData() {
        nowData["name"] = ""
        nowData["desc"] = ""
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-16
     * @Creator          Nueck
     * @FuncPurpose      删除节点
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function remove() {

        var name = nowData["name"]
        if (name === "")
            return

        PCRLogicObject.removeData(nowData["name"])
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-16
     * @Creator          Nueck
     * @FuncPurpose      更新数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function addNewData() {

        PCRLogicObject.updateData(getJson())
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-15
     * @Creator          Nueck
     * @FuncPurpose      保存当前文件为json
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function getJson() {

        let count = pcrListModel.count
        //如果没有文件
        if (count === 0) {
            //暂时不执行后期添加
            return
        }

        let m_json = {}

        m_json["lidTemperature"] = lidTemperature === "" ? "" : Number(lidTemperature)
        m_json["name"] = nowData["name"]
        m_json[PcrConfigStruct.desc] = nowData["desc"]

        var m_list = []
        for (var i = 0; i < count; i++) {
            m_list.push(JSON.parse(JSON.stringify(pcrListModel.get(i))))
        }

        m_json["step"] = m_list

        return m_json
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-15
     * @Creator          Nueck
     * @FuncPurpose      添加上一个阶段节点
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function addLastPhase() {

        //如果小于零则不添加节点
        if (mainIndex < 0)
            return

        pcrListModel.insert(mainIndex, {
                                "times": 1,
                                "ratio": 0,
                                "hold": false,
                                "stageName": "",
                                "innerModel": [{
                                        "ramp": 4.4,
                                        "temperature": 50,
                                        "hour": 0,
                                        "min": 0,
                                        "seconds": 0,
                                        "ratio": 0
                                    }]
                            })
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-13
     * @Creator          Nueck
     * @FuncPurpose      添加下一个阶段节点
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function addNextPhase() {

        pcrListModel.insert(mainIndex + 1, {
                                "times": 1,
                                "ratio": 0,
                                "hold": false,
                                "stageName": "",
                                "innerModel": [{
                                        "ramp": 4.4,
                                        "temperature": 50,
                                        "hour": 0,
                                        "min": 0,
                                        "seconds": 0,
                                        "ratio": 0
                                    }]
                            })
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-15
     * @Creator          Nueck
     * @FuncPurpose      添加上一个步骤节点
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function addLastStep() {

        //如果节点位置小于零则不添加上一个
        if (innerIndex < 0 || mainIndex < 0)
            return

        mainListVew.itemAtIndex(mainIndex)._innerModel.insert(innerIndex, {
                                                                  "ramp": 4.4,
                                                                  "temperature": 50,
                                                                  "hour": 0,
                                                                  "min": 0,
                                                                  "seconds": 0,
                                                                  "ratio": 0
                                                              })
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-14
     * @Creator          Nueck
     * @FuncPurpose      添加下一个步骤节点
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function addNextStep() {

        if (mainIndex < 0)
            return
        mainListVew.itemAtIndex(mainIndex)._innerModel.insert(innerIndex + 1, {
                                                                  "ramp": 4.4,
                                                                  "temperature": 50,
                                                                  "hour": 0,
                                                                  "min": 0,
                                                                  "seconds": 0,
                                                                  "ratio": 0
                                                              })
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-15
     * @Creator          Nueck
     * @FuncPurpose      删除阶段节点
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function removePhase() {

        if (mainIndex < 0)
            return
        pcrListModel.remove(mainIndex)

        //获取阶段中的个数
        var num = pcrListModel.count
        //如果为零
        if (num == 0) {
            mainIndex = -1
            innerIndex = -1
        }
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-15
     * @Creator          Nueck
     * @FuncPurpose      删除步骤节点
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function removeStep() {

        if (mainIndex < 0 || innerIndex < 0)
            return

        //如果只剩下一个则删除阶段
        if (mainListVew.itemAtIndex(mainIndex)._innerModel !== null) {

            var num = mainListVew.itemAtIndex(mainIndex)._innerModel.count
            if (num === 1)
                removePhase()
            else
                mainListVew.itemAtIndex(mainIndex)._innerModel.remove(innerIndex)
        }
    }

    //更新pcr方案列表信息
    function updatePcrTableList(page, num, name) {
        tableModel.clear()

        let obj = pcrLogic.getPcrConfigList(page, num, name)

        if (Object.keys(obj).length === 0)
            return

        //将数据添加到model中
        tableModel.append(obj)
    }
}
