import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import HcsciStyle

Item {
    id: outsideBox

    property string tempContentData: ""

    RowLayout {

        anchors.fill: parent

        CusComboBox {
            id: box
            textRole: "name"
            valueRole: "value"

            model: preloadData
            enabled: _enable
            font.pixelSize: fontPix

            Layout.fillHeight: true
            Layout.fillWidth: true

            //输入的临时数据
            property string tempValue: ""

            onCurrentValueChanged: {

                //把值作为解析目标
                if (currentValue === undefined)
                    contentData = ""
                else
                    contentData = currentValue

                //判断是否有需要改变输入状态的index
                //判断参数是否存在
                if (typeof changeEditValue !== "undefined") {

                    if (currentValue === changeEditValue) {

                        //判断参数是否存在
                        if (typeof changeEditIndex !== "undefined") {
                            if (changeEditIndex > -1)
                                paramComponent.changeToEditIndex(changeEditIndex)
                        }
                    } else {

                        //判断参数是否存在
                        if (typeof changeEditIndex !== "undefined") {
                            if (changeEditIndex > -1)
                                paramComponent.reChangeEditIndex(changeEditIndex)
                        }
                    }
                }
            }

            onEditTextChanged: {

                if (editable) {

                    tempValue = editText

                    contentData = editText

                    //用于可选项
                    if (typeof isStorageManualParam === "undefined")
                        return

                    if (isStorageManualParam) {
                        //用于保存手动输入数据
                        saveManualInputParam(editText)
                    }
                }
            }

            onCurrentTextChanged: {
                if (initialize) {
                    box.displayText = currentText
                }
            }
            onCurrentIndexChanged: {

                if (_button.visible) {
                    if (currentIndex !== -1) {
                        autoBtn.checked = false
                        manualBtn.checked = false
                        editable = false
                    }
                }

                if (initialize) {
                    box.displayText = currentText

                    //切换数据
                    outsideBox.switchData()
                }
            }

            Component.onCompleted: {
                contentData = textContent
                componented()
            }

            Connections {
                target: paramComponent
                function onSwitchOtherData(m_index, m_model) {

                    //判断当前的节点
                    if (m_index !== index)
                        return

                    //将当前的model数据替换
                    preloadData = m_model

                    //重置索引
                    outsideBox.changeIndexToFirst()
                }

                function onSwitchAllData() {
                    outsideBox.switchData()
                    paramBox.swicthSyncData()
                }

                function onChangeToEditIndex(m_index) {

                    if (index === m_index) {

                        manualBtn.visible = true
                        _button.visible = true

                        box.currentIndex = box.indexOfValue(tempContentData)

                        if (box.currentIndex === -1) {

                            if (tempContentData === "")
                                box.currentIndex = 0
                            else {
                                box.tempValue = tempContentData
                                manualBtn.mockClick()
                            }
                        }
                    }
                }

                function onReChangeEditIndex(m_index) {

                    if (index === m_index) {

                        manualBtn.visible = false
                        _button.visible = false

                        box.currentIndex = box.indexOfValue(contentData)

                        if (box.currentIndex === -1) {

                            if (contentData === "")
                                box.currentIndex = 0
                            else {
                                box.tempValue = contentData
                                manualBtn.mockClick()
                            }
                        }
                    }
                }
            }

            Connections {
                target: paramDataView

                //更新下拉菜单数据
                function onRefreshComBoxModel() {

                    //是写手动输入的参数的不更新model参数
                    if (typeof isStorageManualParam !== "undefined") {
                        if (isStorageManualParam)
                            return
                    }

                    if (typeof isReadManualParam !== "undefined") {
                        if (isReadManualParam) {

                            initialize = true

                            box.componented()
                        }
                    }
                }
            }

            function componented() {

                tempContentData = contentData
                //获取model数据
                outsideBox.getModelData()

                //初始化切换关联数据
                outsideBox.switchData()

                outsideBox.setCurrentIndex()

                initialize = true
            }
        }

        Row {

            id: _button
            height: parent.height
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.maximumHeight: autoBtn.width + manualBtn.width + spacing
            spacing: elementSpacing / 2

            Button {
                id: autoBtn
                width: 40
                height: parent.height
                checkable: true
                enabled: _enable
                font.pixelSize: 10

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        autoBtn.mockClick()
                    }
                }
                onCheckedChanged: {
                    if (!checked) {
                        box.currentIndex = box.indexOfValue(textContent)

                        if (box.currentIndex === -1) {
                            box.currentIndex = 0
                        }

                        box.editable = false
                    }
                }

                function mockClick() {

                    manualBtn.checked = false

                    autoBtn.checked = !autoBtn.checked
                    if (autoBtn.checked) {

                        box.currentIndex = -1

                        box.editable = false

                        box.displayText = autoText

                        contentData = autoValue
                    }
                }
            }
            Button {
                id: manualBtn
                width: 40
                height: parent.height
                checkable: true
                enabled: _enable
                font.pixelSize: 10
                text: "手动"

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        manualBtn.mockClick()
                    }
                }

                onCheckedChanged: {
                    if (!checked) {

                        box.currentIndex = box.indexOfValue(textContent)

                        if (box.currentIndex === -1) {
                            box.currentIndex = 0
                        }

                        box.editable = false

                        //用于可选项
                        if (typeof isStorageManualParam === "undefined")
                            return

                        if (isStorageManualParam) {
                            //用于删除手动输入的参数
                            var _index = processLogic.manualParameterList.findIndex(function (element) {
                                return element.index === processLogic.currentNodeIndex.currentIndex
                                        && element.deep === processLogic.currentNodeIndex.deep
                            })

                            if (_index > -1)
                                processLogic.manualParameterList.splice(_index, 1)
                        }
                    }

                    if (initialize) {
                        //用于修复无参数不可发信号问题
                        if (typeof isStorageManualParam === "undefined")
                            return

                        if (isStorageManualParam) {

                            //刷新下拉菜单数据
                            paramDataView.refreshComBoxModel()
                        }
                    }
                }

                function mockClick() {

                    autoBtn.checked = false

                    manualBtn.checked = !manualBtn.checked

                    if (manualBtn.checked) {

                        box.currentIndex = -1

                        box.editable = true

                        box.editText = box.tempValue
                    }
                }
            }

            Component.onCompleted: {

                let manual
                let auto
                //判断
                if (typeof OpenManualBtn === "undefined") {
                    manual = false
                } else {
                    manual = OpenManualBtn
                }

                manualBtn.visible = manual

                if (typeof OpenAutoBtn === "undefined") {
                    auto = false
                } else {
                    auto = OpenAutoBtn
                }

                if (typeof autoName === "undefined") {
                    autoBtn.text = ""
                } else {
                    autoBtn.text = autoName
                }

                autoBtn.visible = auto

                //按钮显示状态
                _button.visible = auto || manual
            }
        }
    }

    //发送切换数据
    function switchData() {

        //使得可选（缺参数不执行）
        if (typeof target === "undefined")
            return

        if (target > -1) {

            if (preloadData.count !== 0) {

                if (preloadData.get(box.currentIndex) === undefined)
                    return

                var obj = preloadData.get(box.currentIndex).associatedData

                switchOtherData(target, obj)
            }
        }
    }

    //切换数据后重新定位数据位置
    function setCurrentIndex() {

        box.currentIndex = box.indexOfValue(tempContentData)

        if (box.currentIndex === -1) {

            let manual
            let auto
            //判断
            if (typeof OpenManualBtn === "undefined") {
                manual = false
            } else {
                manual = OpenManualBtn
            }

            if (typeof OpenAutoBtn === "undefined") {
                auto = false
            } else {
                auto = OpenAutoBtn
            }

            //根据值判断
            if (auto || manual) {
                if (auto && tempContentData === autoValue) {
                    autoBtn.mockClick()
                    return
                } else if (manual && tempContentData !== "") {
                    box.tempValue = tempContentData
                    manualBtn.mockClick()
                } else {
                    box.currentIndex = 0
                }
            } else if (manualBtn.visible == true) {
                if (manualBtn.checked) {
                    box.currentIndex = -1
                    box.editable = true
                    box.editText = tempContentData
                } else {
                    box.currentIndex = 0
                }
            } else {
                box.currentIndex = 0
            }
        }
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-02-07
     * @Creator          Nueck
     * @FuncPurpose      保存手动输入的数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function saveManualInputParam(str) {

        //先遍历数组中有没有当前index
        var list = processLogic.manualParameterList
        for (let i in list) {
            if (list[i].index === processLogic.currentNodeIndex.currentIndex
                    && list[i].deep === processLogic.currentNodeIndex.deep) {

                //更新数据
                processLogic.manualParameterList[i].name = str
                processLogic.manualParameterList[i].value = str

                //刷新下拉菜单数据
                paramDataView.refreshComBoxModel()
                return
            }
        }

        //如果没有数据添加新数据
        //确定json结构一致
        var json = {}
        //用于查找当前的位置，一个节点暂时只能保存一个手动输入信息
        json["index"] = processLogic.currentNodeIndex.currentIndex
        json["deep"] = processLogic.currentNodeIndex.deep

        //用于comboBox解析数据
        json["name"] = str
        json["value"] = str
        processLogic.manualParameterList.push(json)

        //刷新下拉菜单数据
        paramDataView.refreshComBoxModel()
    }


    /*-----------------------------------------------------------------
* @FuncName
* @CreatTime        2023-01-29
* @Creator          Nueck
* @FuncPurpose      获取model数据
* @InputParam       无
* @OutputParam      无
* @Return           无
------------------------------------------------------------------*/
    function getModelData() {

        //清除残留数据
        preloadData.clear()

        //判断当前的数据是不是第一需要加载的数据
        if (typeof firstInitData !== "undefined" && firstInitData) {

            addExtraParam()

            readManualParam()

            //之后加载需要的数据
            preloadData.append(processLogic.paramData.getProcessData(modelType, materialArg))
        } else {
            addExtraParam()

            readManualParam()
        }
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-02-08
     * @Creator          Nueck
     * @FuncPurpose      不在数据的特定参数添加
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function addExtraParam() {

        if (typeof extraModel !== "undefined") {
            //用于把特殊model参数给comBox的model数据
            for (var i = 0; i < extraModel.count; i++) {
                preloadData.append(extraModel.get(i))
            }
        }
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-02-07
     * @Creator          Nueck
     * @FuncPurpose      读取手动参数
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function readManualParam() {

        if (typeof isReadManualParam === "undefined")
            return

        if (isReadManualParam) {
            let data = processLogic.manualParameterList

            for (var i in data) {
                //避免其他的参数影响combox（影响参数有index）
                var json = {}
                json["name"] = data[i].name
                json["value"] = data[i].value
                preloadData.append(json)
            }
        }
    }


    /*-----------------------------------------------------------------
* @FuncName
* @CreatTime        2023-01-17
* @Creator          Nueck
* @FuncPurpose      更改索引位置到第一位置
* @InputParam       无
* @OutputParam      无
* @Return           无
------------------------------------------------------------------*/
    function changeIndexToFirst() {

        box.currentIndex = box.indexOfValue(textContent)

        if (box.currentIndex === -1) {
            box.currentIndex = 0
        }
    }
}
