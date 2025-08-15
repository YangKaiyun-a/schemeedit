import QtQuick
import QtQuick.Controls
import QtQuick.Layouts 1.15
import HcsciStyle
import Backend

Button {
    id: control

    property int topX: bg.width / 2
    property int topY: 0

    property int bottomX: bg.width / 2
    property int bottomY: bg.height

    property ListModel subTextModel: ListModel {}

    property var subText: []

    property alias _text: _text

    //是否启动阴影
    property bool enableShadow: true

    //是否开启闪烁
    property bool flicker: false

    property int _type: -1

    readonly property color clickedBg: Constants.unclickedButtonColor

    readonly property color unclickedBg: Constants.unclickedButtonColor

    readonly property color flashingBg: "#e91e63"

    readonly property color unflashingBg: "#d6d7d7"

    //绘制的背景样式
    property color buttonColor: unclickedBg

    property color clickBorderColor: Constants.clickedButtonBorderColor

    property bool initialized: false

    background: Rectangle {

        id: bg
        anchors.fill: parent
        radius: control.width / 2
        color: "transparent"

        Canvas {
            id: canvas
            anchors.fill: parent
            renderStrategy: Canvas.Threaded
            renderTarget: Canvas.FramebufferObject
            onPaint: {
                var ctx = getContext("2d")
                //重置上下文(解决颜色残留)
                ctx.reset()

                ctx.fillStyle = buttonColor // 画刷颜色
                ctx.fillRule = Qt.WindingFill

                if (control.checked) {
                    ctx.lineWidth = 6 // 画笔颜色
                    ctx.lineJoin = "round"
                    ctx.strokeStyle = clickBorderColor
                }

                ctx.beginPath()
                switch (_type) {
                case ProcessLogicObject.FlowNode:
                    ctx.roundedRect(0, 0, bg.width, bg.height, 10, 10)
                    hoverBg.radius = 6
                    break
                case ProcessLogicObject.GroupNode:
                    ctx.roundedRect(0, 0, bg.width, bg.height, 23, 23)
                    hoverBg.radius = 20
                    break
                case ProcessLogicObject.ConfigNode:
                    ctx.arc(bg.width / 2, bg.height / 2, bg.width / 2, 0, Math.PI * 2, true)

                    ctx.fill()
                    ctx.clip()

                    hoverBg.radius = 9
                    if (control.checked) {

                        ctx.stroke()
                        ctx.beginPath()
                        ctx.moveTo(0, 0)
                        ctx.lineTo(bg.width, 0)

                        ctx.stroke()

                        ctx.beginPath()
                        ctx.moveTo(0, bg.height)
                        ctx.lineTo(bg.width, bg.height)

                        ctx.stroke()
                    }

                    break
                case ProcessLogicObject.MarkNode:
                    ctx.ellipse(0, 0, bg.width, bg.height)
                    hoverBg.radius = control.width
                }

                if (_type !== ProcessLogicObject.ConfigNode) {
                    ctx.fill()
                    ctx.clip()
                    control.checked ? ctx.stroke() : ""
                }
            }
        }

        Rectangle {
            id: hoverBg
            width: canvas.width
            height: canvas.height
            visible: control.hovered
            color: "#8a8a8a"
            opacity: 0.2
        }
    }

    contentItem: ColumnLayout {
        width: control.width - 10
        anchors.centerIn: control

        Text {
            id: _text
            Layout.fillWidth: true
            Layout.fillHeight: true
            text: qsTr(control.text)
            font: control.font
            color: control.checked ? Constants.clickedFontLightColor : Constants.fontBackColor
            elide: Text.ElideRight
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }

        Repeater {
            model: subTextModel

            Row {
                Layout.alignment: Qt.AlignHCenter

                Text {
                    elide: Text.ElideRight
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    text: qsTr(name + ":")
                }

                Text {
                    elide: Text.ElideRight
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    text: qsTr(value)
                }
            }
        }

        Repeater {
            model: subText

            Row {
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignHCenter

                Text {
                    elide: Text.ElideRight
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    text: qsTr(modelData)
                }
            }
        }
    }

    PropertyAnimation {
        id: animation
        target: bg
        property: "opacity"
        running: false
        from: 0.5
        to: 1
        duration: 200
    }

    //实现闪烁
    Timer {
        id: flashing
        interval: 500
        repeat: true
        running: flicker
        property bool bgChangeStatus: true
        onTriggered: {

            if (bgChangeStatus) {
                control.buttonColor = flashingBg
            } else {
                control.buttonColor = unflashingBg
            }

            animation.running = true
            canvas.requestPaint()
            bgChangeStatus = !bgChangeStatus
        }
    }

    onFlickerChanged: {
        if (initialized) {

            //当关闭闪烁时候初始化
            if (!flicker) {
                control.checked ? control.buttonColor = clickedBg : control.buttonColor = unclickedBg
                canvas.requestPaint()
            }
        }
    }

    Component.onCompleted: {
        canvas.requestPaint()

        initialized = true
    }

    //通过点击状态切换颜色
    onCheckedChanged: {

        if (!flicker) {
            control.checked ? control.buttonColor = clickedBg : control.buttonColor = unclickedBg
            animation.running = true
        }

        canvas.requestPaint()
    }
}
