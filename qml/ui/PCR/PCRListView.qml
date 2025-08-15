import QtQuick
import QtQuick.Controls.Universal
import HcsciStyle

Rectangle {
    id: root

    property var _model
    property int _lastY: parent.width
    property alias innerListView: innerListView

    //阶段的index
    property int _index: -1

    //元素宽度
    property int _rowWidth: 300

    property int _width: _model === 0 ? _rowWidth : _rowWidth * innerListView.count

    //温度限制大小
    property int limitTemperature: 100

    property ListView mainlistView
    property real lastViewLineYRatio

    ListView {
        id: innerListView
        anchors.fill: parent
        model: _model
        clip: true
        delegate: pcrContentComponent
        boundsMovement: Flickable.StopAtBounds
        boundsBehavior: Flickable.DragAndOvershootBounds
        //布局改成水平
        orientation: ListView.Horizontal
        //禁止滑动
        interactive: false
    }

    Component {
        id: pcrContentComponent
        Rectangle {
            id: pcrContentEdit

            width: _rowWidth
            height: innerListView.height
            color: "#adadad"
            border.width: 1
            border.color: "#818996"

            //画图的位置
            property real lineYRatio: (1 - temperatureField.text / limitTemperature)

            property bool initialize: false

            property int itemTextHeight: 30

            //上一个的坐标信息
            property real lastLineYRatio: index === 0 ? root.lastViewLineYRatio : innerListView.model.get(
                                                            index - 1).ratio

            Component.onCompleted: {

                initialize = true

                //初始化
                if (index === innerListView.count - 1) {
                    mainlistView.model.setProperty(_index, "ratio", lineYRatio)
                }

                //获取总长度
                pcrView._width = pcrView._width + pcrContentEdit.width
            }

            //如果上一个位置发生变化改变这个视图的绘制
            onLastLineYRatioChanged: {
                canvas2.requestPaint()
            }

            onLineYRatioChanged: {

                innerListView.model.setProperty(index, "ratio", lineYRatio)

                if (index === innerListView.count - 1) {
                    mainlistView.model.setProperty(_index, "ratio", lineYRatio)
                }

                if (initialize) {
                    canvas1.requestPaint()
                    canvas2.requestPaint()
                }
            }

            MouseArea {
                id: area
                anchors.fill: parent
                onClicked: function (mouse) {

                    //点击的时候确定节点位置
                    pcrLogic.mainIndex = root._index
                    pcrLogic.innerIndex = index

                    pcrView.closeClicked()
                    pcrView.forceActiveFocus()
                    pcrContentEdit.color = Constants.clickedFontLightColor
                    pcrContentEdit.color.a = 0.5
                }
            }

            Connections {
                target: pcrView
                function onCloseClicked() {
                    pcrContentEdit.color = "#adadad"
                    pcrContentEdit.color.a = 1
                }
            }

            //画实线位置
            Canvas {
                id: canvas1
                width: pcrContentEdit.width * 2 / 3
                height: pcrContentEdit.height - pcrContentEdit.itemTextHeight * 2 - 30
                anchors.right: pcrContentEdit.right
                anchors.verticalCenter: parent.verticalCenter

                onPaint: {
                    var ctx = getContext("2d")
                    ctx.reset()
                    ctx.lineWidth = 5
                    ctx.strokeStyle = "#385c96"
                    ctx.beginPath()
                    ctx.moveTo(0, canvas1.height * pcrContentEdit.lineYRatio)
                    ctx.lineTo(canvas1.width, canvas1.height * pcrContentEdit.lineYRatio)

                    ctx.stroke()
                }
            }

            //画连接虚线
            Canvas {
                id: canvas2

                width: pcrContentEdit.width / 3
                height: pcrContentEdit.height
                anchors.left: pcrContentEdit.left

                onPaint: {

                    var ctx = getContext("2d")

                    ctx.reset()
                    ctx.lineWidth = 2
                    ctx.setLineDash([4, 2])
                    ctx.strokeStyle = "#3a609e"
                    ctx.beginPath()
                    ctx.moveTo(canvas2.width, canvas1.height * pcrContentEdit.lineYRatio + canvas1.y)
                    ctx.lineTo(0, canvas1.height * pcrContentEdit.lastLineYRatio + canvas1.y)
                    ctx.stroke()
                }
            }

            Item {
                id: temperatureItem

                x: pcrContentEdit.width * 6 / 11
                y: canvas1.height * pcrContentEdit.lineYRatio - itemTextHeight - 10 + canvas1.y

                height: itemTextHeight

                Row {

                    spacing: 10
                    TextField {
                        id: temperatureField
                        width: 45
                        height: itemTextHeight
                        selectByMouse: true
                        focus: true
                        text: temperature
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        validator: RegularExpressionValidator {
                            regularExpression: /^([0-9]|[1-9][0-9]|10[0])$/g
                        }

                        onTextChanged: {
                            if (pcrContentEdit.initialize) {
                                innerListView.model.setProperty(index, "temperature", Number(temperatureField.text))
                            }
                        }
                    }
                    Text {
                        height: itemTextHeight
                        text: qsTr("℃")
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    Text {
                        text: qsTr("∞")
                        height: itemTextHeight
                        visible: stageInput.text === "HOLD" && pcrMainListView.holdModel
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }

            Item {
                id: timeItem

                x: pcrContentEdit.width * 2 / 5
                y: canvas1.height * pcrContentEdit.lineYRatio + 10 + canvas1.y

                height: itemTextHeight

                Row {

                    visible: stageInput.text !== "HOLD" || !pcrMainListView.holdModel

                    spacing: 5
                    TextField {
                        width: 40
                        text: hour
                        height: itemTextHeight
                        selectByMouse: true
                        focus: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        validator: RegularExpressionValidator {
                            regularExpression: /^([0-9][0-9])$/
                        }

                        onTextChanged: {
                            if (pcrContentEdit.initialize && !pcrMainListView.holdModel) {
                                innerListView.model.setProperty(index, "hour", Number(text))
                            }
                        }
                    }
                    Text {
                        height: itemTextHeight
                        text: qsTr(":")
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    TextField {
                        width: 40
                        text: min
                        height: itemTextHeight
                        selectByMouse: true
                        focus: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        validator: RegularExpressionValidator {
                            regularExpression: /^([0-9]|[1-5][0-9]|6[0])$/
                        }
                        onTextChanged: {
                            if (pcrContentEdit.initialize && !pcrMainListView.holdModel) {
                                innerListView.model.setProperty(index, "min", Number(text))
                            }
                        }
                    }
                    Text {
                        height: itemTextHeight
                        text: qsTr(":")
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    TextField {
                        width: 40
                        text: seconds
                        height: itemTextHeight
                        selectByMouse: true
                        focus: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        validator: RegularExpressionValidator {
                            regularExpression: /^([0-9]|[1-5][0-9]|6[0])$/g
                        }

                        onTextChanged: {
                            if (pcrContentEdit.initialize && !pcrMainListView.holdModel) {
                                innerListView.model.setProperty(index, "seconds", Number(text))
                            }
                        }
                    }
                }
            }
        }
    }
}
