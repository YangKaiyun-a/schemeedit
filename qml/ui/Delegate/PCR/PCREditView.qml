import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import View.PCR
import Logic
import HcsciStyle

PcrViewForm {

    id: pcrView

    signal closeClicked
    signal openClicked

    property int fontPix: 16
    property real _width: 0

    CusDialog {
        id: warningDialog
        width: 500
        height: 200
        //模态
        modal: true
        anchors.centerIn: parent
    }

    //主要pcr编辑区域
    Rectangle {
        width: parent.width
        height: parent.height - rowLayout2.y - rowLayout2.height
        anchors.top: rowLayout2.bottom
        color: Constants.bodyBackground

        Rectangle {
            width: parent.width - border.width * 2 - 40
            height: parent.height * 2 / 3
            anchors.horizontalCenter: parent.horizontalCenter

            border.width: 2
            border.color: Constants.backBorder
            color: Constants.bodyDeepBackground

            PCRMainListView {
                id: listView
                anchors.fill: parent
                anchors.horizontalCenter: parent.horizontalCenter

                boundsMovement: Flickable.StopAtBounds
                boundsBehavior: Flickable.DragAndOvershootBounds
            }
        }
    }

    //绑定
    Component.onCompleted: {

        schemeName = pcrLogic.nowData["name"]
        instructions = pcrLogic.nowData["desc"]

        //进入视图中存放listview
        pcrLogic.mainListVew = Qt.binding(function () {
            return listView._listView
        })
        //将热盖温度绑定给pcrLogic
        pcrLogic.lidTemperature = Qt.binding(function () {
            return temperatureText.text
        })

        //热盖温度选框绑定
        pcrLogic.checkBoxState = Qt.binding(function () {
            console.log(checkBoxState.checkState)
            if (checkBoxState.checkState === 2) {
                temperatureText.text = ""
                temperatureText.readOnly = true
            } else {
                temperatureText.readOnly = false
            }

            return checkBoxState.checkState
        })

        //获取pcr方案数据
        pcrLogic.pcrListModel.clear()
        pcrLogic.mainIndex = -1
        pcrLogic.innerIndex = -1
        if (pcrLogic.isAdd === false) {
            console.log(JSON.stringify(pcrLogic.getParamData(pcrLogic.nowData["name"])))
            let obj = pcrLogic.getParamData(pcrLogic.nowData["name"])

            //判断是否有热盖温度
            if (obj.lidTemperature === "") {
                checkBoxState.checkState = 2
                temperatureText.readOnly = true
            }

            temperatureText.text = obj.lidTemperature

            pcrLogic.pcrListModel.append(obj.step)
        }
    }

    //按钮事件处理地方
    //返回主页面
    backBtn.onClicked: {
        mainEditViewForm.returnMainEdit()
    }

    //删除点击的阶段
    deletePhaseBtn.onClicked: {
        console.log("阶段index:" + pcrLogic.mainIndex)
        pcrLogic.removePhase()
    }

    //删除被点击的步骤
    deleteStepsBtn.onClicked: {
        console.log("步骤index:" + pcrLogic.innerIndex)
        pcrLogic.removeStep()
    }

    //选项按钮点击
    optionsBtn.onClicked: {

        //        console.log(JSON.stringify(pcrLogic.pcrListModel.get(0)))
        //        let obj = pcrLogic.mainListVew.itemAtIndex(pcrLogic.mainIndex)._innerModel
        if (pcrLogic.mainIndex === -1) {
            warningDialog.message = "请选择一个步骤"
            warningDialog.onlyConfirm = true
            warningDialog.open()
            return
        }

        dialogHour.text = pcrLogic.mainListVew.itemAtIndex(pcrLogic.mainIndex)._innerModel.get(
                    pcrLogic.innerIndex)["hour"]
        dialogMinute.text = pcrLogic.mainListVew.itemAtIndex(pcrLogic.mainIndex)._innerModel.get(
                    pcrLogic.innerIndex)["min"]
        dialogSecond.text = pcrLogic.mainListVew.itemAtIndex(pcrLogic.mainIndex)._innerModel.get(
                    pcrLogic.innerIndex)["seconds"]
        dialogTemp.text = pcrLogic.mainListVew.itemAtIndex(pcrLogic.mainIndex)._innerModel.get(
                    pcrLogic.innerIndex)["temperature"]
        dialogBtemp.text = pcrLogic.mainListVew.itemAtIndex(pcrLogic.mainIndex)._innerModel.get(
                    pcrLogic.innerIndex)["ramp"]
        selectDialog.open()
    }

    //保存文件
    saveBtn.onClicked: {

        //新加第一次添加新数据，第二次更新数据
        pcrLogic.saveToTable(pcrLogic.getJson())

        pcrLogic.isAdd = false
    }

    //添加节点box1（增加阶段) box2(增加步骤)
    box1.delegate: CusButton {
        width: box1.width
        height: box1.height
        text: qsTr(name)
        _radius: 0

        onClicked: {
            if (name === "之前") {
                pcrLogic.addLastPhase()
            }

            if (name === "之后") {
                pcrLogic.addNextPhase()
            }
        }
    }

    box2.delegate: CusButton {
        width: box2.width
        height: box2.height
        text: qsTr(name)
        _radius: 0
        onClicked: {
            if (name === "之前") {
                pcrLogic.addLastStep()
            }

            if (name === "之后") {
                pcrLogic.addNextStep()
            }
        }
    }

    //选项弹框
    Dialog {
        id: selectDialog
        width: 400
        height: 400
        modal: true
        anchors.centerIn: parent
        closePolicy: Popup.NoAutoClose

        footer: Item {
            implicitWidth: selectDialog.width
            implicitHeight: 60

            Row {
                spacing: 20
                anchors.centerIn: parent
                Button {
                    id: cancel
                    text: "取消"
                    onClicked: {

                        selectDialog.close()
                    }
                }

                Button {
                    id: sureBtn
                    text: "确定"
                    onClicked: {

                        pcrLogic.mainListVew.itemAtIndex(pcrLogic.mainIndex)._innerModel.setProperty(
                                    pcrLogic.innerIndex, "ramp", Number(dialogBtemp.text))

                        selectDialog.close()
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
                Row {
                    spacing: 10
                    Text {
                        id: time
                        text: qsTr("时间")
                        height: 60
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    TextField {
                        id: dialogHour
                        width: 40
                        text: ""
                        height: 60
                        readOnly: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        validator: RegularExpressionValidator {
                            regularExpression: /^([0-9][0-9])$/
                        }
                    }
                    Text {
                        height: 60
                        text: qsTr(":")
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    TextField {
                        id: dialogMinute
                        width: 40
                        text: ""
                        readOnly: true
                        height: 60
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        validator: RegularExpressionValidator {
                            regularExpression: /^([0-9]|[1-5][0-9]|6[0])$/
                        }
                    }
                    Text {
                        height: 60
                        text: qsTr(":")
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    TextField {
                        id: dialogSecond
                        width: 40
                        text: ""
                        height: 60
                        readOnly: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        validator: RegularExpressionValidator {
                            regularExpression: /^([0-9]|[1-5][0-9]|6[0])$/g
                        }
                    }
                }

                Row {
                    spacing: 10
                    Text {
                        id: temperature
                        text: qsTr("温度")
                        height: 60
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    TextField {
                        id: dialogTemp
                        width: 100
                        text: ""
                        readOnly: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        validator: RegularExpressionValidator {
                            regularExpression: /^([0-9]|[1-9][0-9]|10[0])$/g
                        }
                    }
                    Text {
                        height: 60
                        text: qsTr("℃")
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
                Row {
                    spacing: 10
                    Text {
                        id: btemp
                        text: qsTr("变温速度")
                        height: 60
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    TextField {
                        id: dialogBtemp
                        width: 100
                        text: ""
                        height: 60
                        selectByMouse: true
                        focus: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        validator: RegularExpressionValidator {
                            regularExpression: /^[0-9]+\.{0,1}[0-9]{0,2}$/
                        }

                        onTextChanged: {

                        }
                    }
                    Text {
                        height: 60
                        text: qsTr("℃/s")
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }
        }
    }
}
