import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import View.PCR
import HcsciStyle

Item {

    //弹窗
    signal popupWindow(string message, string text)
    property string popInfo: ""

    property var buttonList: ["新建", "修改", "删除"]

    //表
    CusTableView {
        id: pcrTableView
        width: parent.width - 40
        height: parent.height * 6 / 7
        anchors.centerIn: parent

        tableHeaderData: ["名称", "说明"]
        _buttonList: buttonList
        model: pcrLogic.tableModel
        tableList: pcrLogic.tableList

        onMyCheckStateChanged: function (index, state) {

            if (state === Qt.Checked) {
                pcrLogic.checkList.push(index)
            } else {
                let i = pcrLogic.checkList.indexOf(index)
                pcrLogic.checkList.splice(i, 1)
            }
        }

        searchBtn.onClicked: {
            pcrLogic.checkList = []
            pcrTableView.closeAllCheck()
            pcrLogic.updatePcrTableList(-1, -1, answerRow.displayText)
        }
    }

    Component.onCompleted: {
        pcrLogic.checkList = []
        pcrTableView.closeAllCheck()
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
                planName.isReadOnly = false
                dataDialog.open()
                break
            case "修改":

                if (pcrLogic.checkList.length === 1) {
                    pcrLogic.isAdd = false
                    planName.textContent = pcrLogic.tableModel.get(pcrLogic.checkList[0]).name
                    planDesc.textContent = pcrLogic.tableModel.get(pcrLogic.checkList[0]).desc
                    planName.isReadOnly = true

                    dataDialog.open()
                } else {
                    popupWindow("请选择一个方案", "")
                }
                break
            case "删除":
                if (pcrLogic.checkList.length === 1) {
                    popupWindow("删除将无法恢复，确认删除？", "delete")
                } else {
                    popupWindow("请选择一个方案", "")
                }
                break
            }
        }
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

                        pcrLogic.checkList = []

                        //清除
                        clearContent()
                        pcrTableView.closeAllCheck()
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
                                popupWindow("方案名称必填", "")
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
                    isReadOnly: false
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

    //处理弹窗信号
    Connections {
        target: pcrTablesView
        function onPopupWindow(messages, text) {
            popInfo = text
            switch (text) {
            case "delete":
                mainWarnDialog.onlyConfirm = false
                break
            default:
                mainWarnDialog.onlyConfirm = true
            }
            mainWarnDialog.message = messages
            mainWarnDialog.open()
        }
    }

    //处理弹窗选择信号的问题
    Connections {
        target: mainWarnDialog
        function onAccepted() {

            switch (popInfo) {
            case "delete":

                let obj = pcrLogic.removeData(pcrLogic.tableModel.get(pcrLogic.checkList[0]).name)
                if (obj.status) {
                    pcrLogic.checkList = []
                    pcrLogic.updatePcrTableList(-1, -1, "")
                } else {
                    popupWindow(obj.desc, "")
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
}
