import QtQuick
import QtQuick.Controls
import Backend

ProcessTableLogicObject {

    signal sendData(var data)

    //是否是新增
    property bool isAddFlag: false

    //存储当前表格行数据
    property var nowRowData: {
        "id": 0,
        "e_name": "",
        "name": "",
        "flux": "1",
        "desc": "",
        "create_time": "",
        "modify_time": "",
        "is_child_node": false
    }

    //流程列表的数据
    property ListModel tableModel: ListModel {}

    //存放ProcessLogic对象(作为访问processLogic的数据)
    property ProcessLogic innerProcessLogic


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-30
     * @Creator          Nueck
     * @FuncPurpose      更新列表的数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    onProcessTableMapChanged: {
        //更新表格数据
        updateProcessTableList()
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-21
     * @Creator          Nueck
     * @FuncPurpose      tablemodel和流程model转成c++需要的数据和更新数据
     * @InputParam
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function saveNowRowData() {

        //将流程中的数据拿到
        let data = innerProcessLogic.processModelToJson()

        let json = nowRowData

        json["modelData"] = data

        //设置手动参数
        json["manualInputList"] = innerProcessLogic.manualParameterList

        //保存到相应位置
        if (!isAddFlag) {

            let obj = processTableLogic.update(nowRowData["e_name"], json)

            if (!obj.status)
                //更新数据
                return false

            return true
        } else {
            let obj = processTableLogic.add(json)

            if (!obj.status)
                return false

            //添加一次后改变（添加数据）状态
            isAddFlag = false
            return true
        }
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-30
     * @Creator          Nueck
     * @FuncPurpose      把当前选择的数据添加到临时数据json
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function updateNowRowData(listIndex) {

        nowRowData["id"] = tableModel.get(listIndex).id
        nowRowData["e_name"] = tableModel.get(listIndex).e_name
        nowRowData["name"] = tableModel.get(listIndex).name
        nowRowData["flux"] = tableModel.get(listIndex).flux
        nowRowData["desc"] = tableModel.get(listIndex).desc
        nowRowData["create_time"] = tableModel.get(listIndex).create_time
        nowRowData["modify_time"] = tableModel.get(listIndex).modify_time
        nowRowData["is_child_node"] = tableModel.get(listIndex).is_child_node
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-30
     * @Creator          Nueck
     * @FuncPurpose      重置NowRowData数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function resetNowRowData() {

        //重置数据
        nowRowData["id"] = 0
        nowRowData["e_name"] = ""
        nowRowData["name"] = ""
        nowRowData["flux"] = "1"
        nowRowData["desc"] = ""
        nowRowData["create_time"] = ""
        nowRowData["modify_time"] = ""
        nowRowData["is_child_node"] = false
    }

    //更新表格数据
    function updateProcessTableList() {

        //将选择重置后重置数据
        tableModel.clear()

        let obj = processTableLogic.getProcessTableLists()

        if (Object.keys(obj).length === 0)
            return

        //将数据添加到model中
        tableModel.append(obj.model)
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-30
     * @Creator          Nueck
     * @FuncPurpose      初始化数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function initializeData() {

        isAddFlag = false
        innerProcessLogic.processModel.clear()
        innerProcessLogic.nodeDataModel.clear()
        //清除手动参数
        innerProcessLogic.manualParameterList = []
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-30
     * @Creator          Nueck
     * @FuncPurpose      加载流程中的数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function loadProcessData() {

        //将右侧数据清空
        innerProcessLogic.nodeDataModel.clear()
        innerProcessLogic.processModel.clear()

        var name = nowRowData["e_name"]
        //名称如果为空不加载UI视图
        if (name === "")
            return
        let processData = processTableLogic.getProcessTable(name)

        //清空后
        innerProcessLogic.manualParameterList=[]
        //加载手动输入名称
        innerProcessLogic.manualParameterList = processData.manualInputList

        //如果是修改需要加载UI文件
        if (!isAddFlag) {

            //加载UI数据
            innerProcessLogic.processModel.append(processData.modelData)

        }
    }
}
