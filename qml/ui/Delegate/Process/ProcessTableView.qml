import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import HcsciStyle

CusTableView {
    id: processTableView
    property var buttonList: ["新建", "查看", "修改", "删除", "导入", "导出"]

    property bool bFlag: true //true:导入，false:导出

    implicitWidth: 1920
    implicitHeight: 1080

    model: processTableLogic.tableModel

    tableList: processTableLogic.tableList

    _buttonList: buttonList

    //搜索
    searchBtn.onClicked: {
        processTableLogic.isAddFlag = true
        processTableLogic.checkList = []
        processTableLogic.queryStr = answerRow.displayText
    }

    onMyCheckStateChanged: (index, state) => processTableLogic.checkStateChanged(index, state)

    Component.onCompleted: () => processTableLogic.updateProcessTableList()

    Connections {
        target: processTableView

        function onButtonClick(index) {
            let name = buttonList[index]

            switch (name) {
            case "新建":
                processTableLogic.isAddFlag = true
                planName.isReadOnly = false
                processTableLogic.resetNowRowData()
                //更改不使用查看
                processLogic.isViewProcess = false
                dataDialog.open()
                break
            case "查看":

                if (processTableLogic.checkList.length === 1) {
                    processTableLogic.isAddFlag = false

                    //更改使用查看
                    processLogic.isViewProcess = true

                    //更新NowData数据
                    processTableLogic.updateNowRowData()

                    //更换视图
                    mainEditViewForm.switchEditPage()
                    pageLoader.sourceComponent = processEdit
                } else {
                    popupWindow("请选择一个方案", "")
                }
                break
            case "修改":

                if (processTableLogic.checkList.length === 1) {
                    processTableLogic.isAddFlag = false

                    //更改不使用查看
                    processLogic.isViewProcess = false

                    //更新NowData数据
                    processTableLogic.updateNowRowData()
                    //把当前数据存在弹窗中的
                    planName.textContent = processTableLogic.nowRowData["name"]
                    planFlux.textContent = processTableLogic.nowRowData["flux"]
                    planDesc.textContent = processTableLogic.nowRowData["desc"]

                    //方案名称不能修改
                    planName.isReadOnly = true

                    dataDialog.open()
                } else {
                    popupWindow("请选择一个方案", "")
                }
                break
            case "删除":

                if (processTableLogic.checkList.length === 1) {
                    popupWindow("删除将无法恢复，确认删除？", "delete")
                } else {
                    popupWindow("请选择一个方案", "")
                }
                break
            case "导入":
                bFlag = true
                fds.open()
                break
            case "导出":
                bFlag = false
                if (processTableLogic.checkList.length === 1) {
                    fds.open()
                } else {
                    popupWindow("请选择一个方案", "")
                }
                break
            }
        }
    }
    //文件对话框
    FileDialog {
        id: fds
        title: "选择文件"
        nameFilters: ["Sch files (*.sch)"]
        fileMode: bFlag ? FileDialog.OpenFile : FileDialog.SaveFile
        onAccepted: {
            //导入流程
            if (bFlag) {
                let abj = processTableLogic.importFile(fds.selectedFile)
                console.log(JSON.stringify(abj))
                if (abj.status) {
                    popupWindow(abj.desc, "")
                    processTableLogic.updateProcessTableList()
                } else {
                    popupWindow(abj.desc, "")
                }
            } else {

                //导出流程
                if (processTableLogic.checkList.length == 1) {
                    let obj = processTableLogic.exportFile(processTableLogic.nowRowData["e_name"],
                                                           processTableLogic.nowRowData, fds.selectedFile)
                    if (obj.status) {
                        popupWindow(obj.desc, "")
                    } else {
                        popupWindow(obj.desc, "")
                    }
                } else {
                    popupWindow("只能选择一个", "")
                }
            }
        }
    }
}
