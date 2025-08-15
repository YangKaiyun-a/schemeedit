import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import HcsciStyle
import "./Form"

Item {

    property var buttonList: ["新建", "删除"]
    property var operationList: ["删除", "编辑"]

    //表
    CusTableView {
        id: pcrTableView
        width: parent.width - 40
        height: parent.height * 6 / 7
        anchors.centerIn: parent

        tableHeaderData: ["名称", "说明"]
        _buttonList: buttonList
        _operationList: operationList
        model: pcrLogic.tableModel
        tableList: pcrLogic.tableList
        cusDialog: mainWarnDialog

        operationWidth: 200

        //搜索按钮
        searchBtn.onClicked: {
            pcrLogic.updatePcrTableList(-1, -1, answerRow.displayText)
        }
    }

    Component.onCompleted: {
        pcrTableView.cancelAllCheck()
        pcrLogic.updatePcrTableList(-1, -1, "")
    }

    Connections {
        target: pcrTableView

        function onButtonClick(index) {

            let buttonName = buttonList[index]
            //新建
            switch (buttonName) {
            case "新建":
                pcrLogic.isAdd = true
                dataDialog.open()
                break
            case "删除":
                if (pcrTableView.checkList.length > 0)
                    pcrTableView.popupWindow("删除选择项，确认删除？", "deleteSelect", -1)
                else
                    pcrTableView.popupWindow("请选择至少一个方案", "", -1)
                break
            }
        }

        function onOperationClick(index, listIndex) {

            let buttonName = operationList[index]
            //新建
            switch (buttonName) {
            case "编辑":
                pcrLogic.isAdd = false
                planName.textContent = pcrLogic.tableModel.get(listIndex).name
                planDesc.textContent = pcrLogic.tableModel.get(listIndex).desc
                dataDialog.open()
                break
            case "删除":
                pcrTableView.popupWindow("删除将无法恢复，确认删除？", "delete", listIndex)
                break
            }
        }
    }

    //处理弹窗选择信号的问题
    Connections {
        target: mainWarnDialog
        function onAccepted() {

            switch (pcrTableView.popInfo) {
            case "deleteSelect":

                for (var i in pcrTableView.checkList) {
                    pcrLogic.removeData(pcrLogic.tableModel.get(pcrTableView.checkList[i]).name)
                }
                pcrLogic.updatePcrTableList(-1, -1, "")
                break
            case "delete":
                let obj = pcrLogic.removeData(pcrLogic.tableModel.get(pcrTableView._listIndex).name)
                if (obj.status) {
                    pcrLogic.updatePcrTableList(-1, -1, "")
                } else {
                    pcrTableView.popupWindow(obj.desc, "")
                }
                break
            default:
                mainWarnDialog.close()
            }
        }
        function onRejected() {
            mainWarnDialog.close()
        }
    }

    //清除填写
    function clearContent() {
        planName.clear()
        planDesc.clear()
    }

    //新增、修改的对话框
    Dialog {
        id: dataDialog
        width: 600
        height: 600
        modal: true
        anchors.centerIn: parent
        closePolicy: Popup.NoAutoClose

        title: pcrLogic.isAdd ? "新增PCR方案" : "修改PCR方案"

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
                        //清除
                        clearContent()
                        pcrTableView.cancelAllCheck()
                        dataDialog.close()
                    }
                }
                Button {
                    id: nextStep
                    text: "下一步"
                    onClicked: {
                        //新建方案
                        if (pcrLogic.isAdd) {
                            if (pcrLogic.nowData["name"] !== "") {
                                //                                console.log(JSON.stringify(pcrLogic.judgeNameExist(pcrLogic.nowData["name"])))
                                let obj = pcrLogic.judgeNameExist(pcrLogic.nowData["name"])

                                if (obj.status === false) {
                                    popupWindow(obj.desc, "")
                                    return
                                }

                                dataDialog.close()

                                mainEditViewForm.switchEditPage()
                                pcrLoader.sourceComponent = pcrEditViewComponent
                            } else {
                                pcrTableView.popupWindow("方案名称必填", "")
                            }
                        } else {
                            //修改方案
                            dataDialog.close()

                            mainEditViewForm.switchEditPage()
                            pcrLoader.sourceComponent = pcrEditViewComponent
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
                        pcrLogic.nowData["name"] = contentData
                    }
                }
                TextForm {
                    id: planDesc
                    width: 250
                    state: "TextField"
                    inputName: "说明"
                    onContentDataChanged: {
                        pcrLogic.nowData["desc"] = contentData
                    }
                }
            }
        }
    }
}
