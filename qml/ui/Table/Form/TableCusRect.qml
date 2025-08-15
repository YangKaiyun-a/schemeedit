import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Universal
import HcsciStyle

Button {

    id: control
    checkable: true
    property string positionName: ""
    property int textHeight: 20

    property string drawType: "RectSolidlLine"

    background: Item {

        Column {
            anchors.fill: parent
            spacing: 0
            Text {
                id: positionText
                text: qsTr(positionName)
                width: parent.width
                height: textHeight
            }
            Item {
                id: drawItem
                width: parent.width
                height: parent.height - textHeight

                //绘制边缘线
                Canvas {
                    id: drawItemCanvas
                    width: parent.width - 4
                    height: parent.height - 4
                    anchors.centerIn: parent
                    renderStrategy: Canvas.Threaded
                    renderTarget: Canvas.FramebufferObject

                    onPaint: {
                        var ctx = getContext("2d")
                        //重置上下文(解决颜色残留)
                        ctx.reset()

                        ctx.lineWidth = 2
                        if (control.checked)
                            ctx.strokeStyle = Constants.stackClickedFontColor
                        else
                            ctx.strokeStyle = Constants.greyBorder

                        ctx.beginPath()
                        switch (drawType) {
                        case "RectSolidlLine":
                            ctx.roundedRect(0, 0, width, height, 0, 0)
                            break
                        case "RectDottedLine":
                            ctx.setLineDash([2, 2])
                            ctx.roundedRect(0, 0, width, height, 0, 0)
                            break
                        case "HeatSeal":
                            ctx.setLineDash([4, 2])
                            ctx.beginPath()
                            ctx.moveTo(0, 0)
                            ctx.lineTo(0, height / 3)
                            ctx.stroke()

                            ctx.beginPath()
                            ctx.moveTo(0, 0)
                            ctx.lineTo(width, 0)
                            ctx.stroke()

                            ctx.beginPath()
                            ctx.moveTo(width, 0)
                            ctx.lineTo(width, height / 3)
                            ctx.stroke()

                            ctx.beginPath()
                            ctx.moveTo(0, height / 3)
                            ctx.lineTo(width / 5 - 1, height / 3)
                            ctx.stroke()

                            ctx.beginPath()
                            ctx.moveTo(width, height / 3)
                            ctx.lineTo(width * 4 / 5 + 1, height / 3)
                            ctx.stroke()

                            ctx.roundedRect(width / 5, height / 3, width * 3 / 5, height * 2 / 3, 0, 0)
                        }

                        ctx.stroke()
                    }
                }
            }
        }
    }

    onClicked: {
        tableContentView.closeAllRectChecked()
        control.checked = true
        drawItemCanvas.requestPaint()
    }

    Connections {
        target: tableContentView
        function onCloseAllRectChecked() {
            control.checked = false
            drawItemCanvas.requestPaint()
        }
    }
}
