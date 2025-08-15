import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Controls.Universal
import HcsciStyle
import "./Form"

Flickable {

    id: pcrMainListView

    property alias _listView: listView

    property bool holdModel: false

    clip: true

    contentWidth: Math.max(listView.width, width)
    contentHeight: height

    boundsMovement: Flickable.StopAtBounds
    boundsBehavior: Flickable.DragAndOvershootBounds

    MouseArea {
        anchors.fill: parent
        onClicked: pcrMainListView.forceActiveFocus()
    }

    ListView {
        id: listView
        width: _width
        height: parent.height - horizontalScrollBar.height
        clip: true
        interactive: false
        //布局改成水平
        orientation: ListView.Horizontal

        model: pcrLogic.pcrListModel
        delegate: pcrEdit
    }

    ScrollBar.horizontal: ScrollBar {
        id: horizontalScrollBar
        height: 12
        policy: ScrollBar.AlwaysOn
    }

    Component {
        id: pcrEdit

        Rectangle {
            id: pcrRect
            width: pcrListView._width + border.width * 2
            height: listView.height
            border.width: 1
            border.color: "#818996"

            //设置内部的model
            property ListModel _innerModel: innerModel

            //默认第一次加载不去触发文本改动信号函数
            property bool initialize: false

            Connections {
                target: pcrView

                //被点击时候的选框
                function onCloseClicked() {
                    pcrRect.border.width = 1
                    pcrRect.border.color = "#818996"
                }
                function onOpenClicked() {
                    pcrRect.border.width = 4
                    pcrRect.border.color = "#bac6d9"
                }
            }

            ColumnLayout {
                width: parent.width - border.width * 2
                height: parent.height - border.width * 2
                anchors.centerIn: parent

                spacing: 0

                //阶段显示位置
                Rectangle {
                    Layout.fillWidth: true
                    Layout.minimumHeight: 50
                    color: "#bababa"
                    border.width: 1
                    border.color: "#818996"

                    TextField {
                        id: stageInput

                        property string tempValue: ""
                        property string stageSequence: "阶段" + (index + 1)

                        height: parent.height
                        width: parent.width / 2
                        verticalAlignment: TextInput.AlignVCenter
                        horizontalAlignment: TextInput.AlignHCenter
                        anchors.horizontalCenter: parent.horizontalCenter

                        visible: false
                        onTextChanged: {
                            if (text !== "HOLD")
                                tempValue = stageInput.text
                            pcrLogic.pcrListModel.setProperty(index, "stageName", text)
                        }
                        onActiveFocusChanged: {
                            if (!activeFocus) {
                                reset()
                            }
                        }

                        Keys.onEnterPressed: reset()
                        Keys.onReturnPressed: reset()

                        function reset() {
                            stageInput.visible = false
                            stageText.visible = true
                        }

                        Component.onCompleted: {
                            if (typeof stageName !== "undefined") {
                                if (stageName === "") {
                                    stageInput.text = qsTr("阶段" + (index + 1))
                                } else if (stageName === "HOLD" && hold) {
                                    stageInput.text = "HOLD"
                                    stageInput.tempValue = qsTr("阶段" + (index + 1))
                                } else {
                                    stageInput.text = qsTr(stageName)
                                }
                            }
                        }
                    }

                    Text {
                        id: stageText
                        text: stageInput.text
                        anchors.fill: parent
                        font.weight: Font.Normal
                        font.pixelSize: fontPix
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter

                        MouseArea {
                            anchors.fill: parent
                            onDoubleClicked: {

                                if (stageInput.text !== "HOLD") {
                                    stageInput.visible = true
                                    stageText.visible = false
                                    stageInput.forceActiveFocus()
                                }
                            }
                        }
                    }
                    CusButton {
                        id: holdBtn
                        width: 50
                        height: 30
                        text: "HOLD"
                        visible: index === listView.count - 1
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: 20
                        checkable: true
                        checked: false
                        onClicked: {
                            if (pcrListView.innerListView.count > 1) {
                                return
                            }
                        }
                        onCheckedChanged: {

                            if (checked) {
                                stageInput.text = "HOLD"
                                pcrMainListView.holdModel = true
                                cycleInput.text = "∞"
                                cycleInput.readOnly = true
                                pcrLogic.pcrListModel.setProperty(index, "hold", true)
                            } else {
                                stageInput.text = stageInput.tempValue
                                pcrMainListView.holdModel = false
                                cycleInput.readOnly = false
                                cycleInput.text = cycleRect.tempCycleNum
                                pcrLogic.pcrListModel.setProperty(index, "hold", false)
                            }
                        }

                        Component.onCompleted: {
                            if (hold) {
                                holdBtn.checked = true
                            }
                        }

                        Connections {
                            target: pcrView
                            function onCloseAllHoldModel() {
                                holdBtn.checked = false
                            }
                        }
                    }
                }

                //中间流程
                PCRListView {
                    id: pcrListView
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    _index: index
                    _model: pcrRect._innerModel
                    lastViewLineYRatio: index > 0 ? listView.model.get(index - 1).ratio : 1
                    mainlistView: listView
                }

                //下面循环位置
                Rectangle {
                    id: cycleRect
                    Layout.fillWidth: true
                    Layout.minimumHeight: 100
                    color: "#bababa"
                    border.width: 1
                    border.color: "#818996"

                    property int tempCycleNum: 1
                    Row {
                        anchors.centerIn: parent
                        spacing: 10

                        Text {
                            width: 80
                            height: 40
                            text: qsTr("循环次数")
                            font.weight: Font.Normal
                            font.pixelSize: fontPix
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }

                        TextField {
                            id: cycleInput
                            width: 50
                            height: 30
                            text: times
                            anchors.verticalCenter: parent.verticalCenter
                            validator: RegularExpressionValidator {
                                regularExpression: /^([0-9]{2})/g
                            }
                            onTextChanged: {
                                if (pcrRect.initialize) {
                                    if (text === "∞")
                                        return

                                    var num = Number(text)
                                    if (!holdModel) {
                                        cycleRect.tempCycleNum = num
                                    }
                                    pcrLogic.pcrListModel.setProperty(index, "times", num)
                                }
                            }
                        }
                    }
                }
            }

            Component.onCompleted: {

                //避免边缘丢失
                pcrView._width = pcrView._width + border.width * 2
                initialize = true
            }
        }
    }
}
