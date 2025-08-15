import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import HcsciStyle

CusTableView {
    id: processTableView
    property var buttonList: ["新建", "删除", "导入", "导出"]

    property var operationList: ["删除", "编辑", "查看"]

    property bool bFlag: true       //true:导入，false:导出

    model: processTableLogic.tableModel

    tableList: ["name", "flux", "desc", "create_time", "modify_time", "is_child_node"]

    cusDialog: mainWarnDialog

    tableHeaderData: ["名称", "通量", "说明", "创建时间", "修改时间", "子流程"]

    _buttonList: buttonList
    _operationList: operationList

    //搜索
    searchBtn.onClicked: {
        processTableLogic.isAddFlag = true
        processTableLogic.queryStr = answerRow.displayText
    }

    Component.onCompleted: {
        processTableLogic.updateProcessTableList()
    }

    Connections {
        target: processTableView

        function onButtonClick(index) {
            let name = buttonList[index]

            switch (name) {
            case "新建":
                processTableLogic.isAddFlag = true
                processTableLogic.resetNowRowData()

                //更改不使用查看
                processLogic.isViewProcess = false
                dataDialog.open()
                break
            case "删除":
                if (checkList.length > 0)
                    popupWindow("删除选择项，确认删除？", "deleteSelect", -1)
                else
                    popupWindow("请选择至少一个方案", "", -1)
                break
            case "导入":
                bFlag = true
                fds.open()
                break
            case "导出":
                bFlag = false
                if (checkList.length === 1) {
                    //更新NowData数据
                    processTableLogic.updateNowRowData(checkList[0])
                    fds.open()
                } else {
                    popupWindow("请选择一个方案", "", -1)
                }
                break
            }
        }

        function onOperationClick(index, listIndex) {

            let buttonName = operationList[index]
            //新建
            switch (buttonName) {
            case "编辑":

                processTableLogic.isAddFlag = false

                //更改不使用查看
                processLogic.isViewProcess = false

                //更新NowData数据
                processTableLogic.updateNowRowData(listIndex)
                //把当前数据存在弹窗中的
                planName.textContent = processTableLogic.nowRowData["name"]
                planFlux.textContent = processTableLogic.nowRowData["flux"]
                planDesc.textContent = processTableLogic.nowRowData["desc"]

                if (processTableLogic.nowRowData["is_child_node"])
                    subprocess.textContent = "子流程"
                else
                    subprocess.textContent = "主流程"
                dataDialog.open()

                break
            case "删除":
                popupWindow("删除将无法恢复，确认删除？", "delete", listIndex)
                break
            case "查看":

                processTableLogic.isAddFlag = false

                //更改使用查看
                processLogic.isViewProcess = true

                //更新NowData数据
                processTableLogic.updateNowRowData(listIndex)

                //更换视图
                mainEditViewForm.switchEditPage()
                pageLoader.sourceComponent = processEdit

                break
            }
        }
    }

    //处理弹窗选择信号的问题
    Connections {
        target: mainWarnDialog
        function onAccepted() {

            switch (processTableView.popInfo) {
            case "deleteSelect":

                for (var i in checkList) {
                    let name = processTableLogic.tableModel.get(checkList[i]).e_name
                    processTableLogic.remove(name)
                }

                processTableLogic.updateProcessTableList()
                break
            case "delete":

                let name = processTableLogic.tableModel.get(_listIndex).e_name

                let obj = processTableLogic.remove(name)

                if (!obj.status)
                    popupWindow(obj.desc, "")
                processTableLogic.updateProcessTableList()

                break
            default:
                mainWarnDialog.close()
            }
        }
        function onRejected() {
            mainWarnDialog.close()
        }
    }

    //文件对话框
    FileDialog {
        id: fds
        title: "选择文件"
        nameFilters: ["Sch files (*.sch)"]
        fileMode: bFlag ? FileDialog.OpenFile : FileDialog.SaveFile

        property string exportName: ""
        onAccepted: {
            //导入流程
            if (bFlag) {
                let abj = processTableLogic.importFile(fds.selectedFile)

                if (abj.status) {
                    popupWindow(abj.desc, "", -1)
                    processTableLogic.updateProcessTableList()
                } else {
                    popupWindow(abj.desc, "", -1)
                }
            } else {

                let name = processTableLogic.tableModel.get(checkList[0]).e_name

                let obj = processTableLogic.exportFile(name, processTableLogic.nowRowData, fds.selectedFile)
                if (obj.status) {
                    popupWindow(obj.desc, "", -1)
                } else {
                    popupWindow(obj.desc, "", -1)
                }
            }
        }
    }

    //新增、修改的对话框(这一块之后会删除所以这一部分随便实现功能)
    Dialog {
        id: dataDialog
        width: 600
        height: 600
        modal: true
        anchors.centerIn: parent
        closePolicy: Popup.NoAutoClose

        title: dataDialog.visible ? processTableLogic.isAddFlag ? "新增流程" : "修改流程" : ""

        footer: Item {
            implicitWidth: dataDialog.width
            implicitHeight: 60
            Row {
                spacing: 20
                anchors.centerIn: parent
                Button {
                    id: cancel
                    text: "取消"
                    onClicked: {
                        processTableLogic.isAddFlag = false
                        processTableLogic.updateProcessTableList()
                        dataDialog.close()
                    }
                }
                Button {
                    id: nextStep
                    text: "下一步"
                    onClicked: {
                        //新建流程
                        if (processTableLogic.isAddFlag) {
                            if (judgeNull()) {
                                if (processTableLogic.judgeNameSame(processTableLogic.nowRowData["name"])) {
                                    popupWindow("方案名称相同无法添加", "")
                                    return
                                }
                                dataDialog.close()

                                mainEditViewForm.switchEditPage()
                                pageLoader.sourceComponent = processEdit
                            } else {
                                popupWindow("方案名称和通量必填", "")
                            }
                        } else {
                            //修改流程
                            if (judgeNull()) {
                                dataDialog.close()

                                mainEditViewForm.switchEditPage()
                                pageLoader.sourceComponent = processEdit
                            } else {
                                popupWindow("方案名称和通量必填", "")
                            }
                        }
                    }
                }
            }
        }
        contentItem: Item {
            id: dialogContent

            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            Column {
                spacing: 20
                TextForm {
                    id: planName
                    width: 250
                    state: "TextField"
                    inputName: "方案名称"
                    onContentDataChanged: {
                        processTableLogic.nowRowData["name"] = contentData
                    }
                }
                TextForm {
                    id: planFlux
                    width: 250
                    state: "ComboBox"
                    inputName: "通量"
                    comBoxModel: ["1", "8", "16", "24", "48"]
                    onContentDataChanged: {
                        processTableLogic.nowRowData["flux"] = contentData
                    }
                }
                TextForm {
                    id: planDesc
                    width: 250
                    state: "TextField"
                    inputName: "说明"
                    onContentDataChanged: {
                        processTableLogic.nowRowData["desc"] = contentData
                    }
                }

                TextForm {
                    id: subprocess
                    width: 250
                    state: "ComboBox"
                    inputName: "是否是子流程"
                    comBoxModel: ["主流程", "子流程"]
                    onContentDataChanged: {

                        if (contentData === "子流程") {
                            processTableLogic.nowRowData["is_child_node"] = true
                        } else {
                            processTableLogic.nowRowData["is_child_node"] = false
                        }
                    }
                }
            }
        }
    }

    //判断数据是否为空
    function judgeNull() {
        if (planName.contentData === "" || planFlux.contentData === "") {
            return false
        } else {
            return true
        }
    }

    function clearContent() {
        planName.clear()
        planFlux.clear()
        planDesc.clear()
    }
}
