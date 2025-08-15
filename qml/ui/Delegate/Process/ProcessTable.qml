import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import HcsciStyle

Item {

    id: processTable

    implicitWidth: 1920
    implicitHeight: 1080

    //弹窗
    signal popupWindow(string message, string text)
    property string popInfo: ""

    ProcessTableView {
        id: processListComponent
        width: parent.width - 40
        height: parent.height * 6 / 7
        anchors.centerIn: parent
    }

    //新增、修改的对话框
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
                        processTable.clearContent()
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
            }
        }
    }

    //处理弹窗信号
    Connections {
        target: processTable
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
                let obj = processTableLogic.remove(processTableLogic.nowRowData["e_name"])
                if (!obj.status)
                    popupWindow(obj.desc, "")
                break
            default:
                mainWarnDialog.close()
            }
        }
        function onRejected() {
            mainWarnDialog.close()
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
