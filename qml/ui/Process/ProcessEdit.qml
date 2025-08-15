import QtQuick
import QtQuick.Controls
import HcsciStyle
import Backend
import "./Form"

Item {

    Rectangle {
        id: bgRect

        anchors.centerIn: parent
        width: parent.width - 20
        height: parent.height - 20

        color: Constants.bodyDeepBackground
        border.color: Constants.backBorder

        radius: 5

        //关闭check状态
        signal closeChecked

        //分支按钮关闭显示
        signal closeBranchChecked

        property int buttonHeight: 48

        property int buttonWidth: 100

        property int topM: 20

        Flickable {
            id: flickable
            anchors.fill: parent

            contentHeight: Math.max(bgRect.height, listView.contentHeight + bgRect.topM * 2)
            contentWidth: bgRect.width
            ScrollIndicator.vertical: ScrollIndicator {}
            ScrollIndicator.horizontal: ScrollIndicator {}
            boundsBehavior: Flickable.StopAtBounds
            clip: true

            MouseArea {
                id: area
                anchors.fill: parent
                onClicked: {
                    flickable.forceActiveFocus()
                    bgRect.closeBranchChecked()
                    bgRect.closeChecked()
                    //清空选择的节点
                    processLogic.resetCurrentNodeIndex()
                }

                onPressed: {
                    canvas.lastX = mouseX
                    canvas.lastY = mouseY
                    flickable.interactive = false
                    canvas.isClear = false
                }

                onPositionChanged: {
                    canvas.requestPaint()
                }
                onReleased: {
                    canvas.isClear = true
                    canvas.requestPaint()
                    flickable.interactive = true
                }
            }
            ListView {
                id: listView

                //标志当前的深度
                property int currentDeep: 0

                anchors.top: parent.top
                anchors.topMargin: bgRect.topM

                width: 140

                height: Math.max(bgRect.height, bgRect.buttonHeight * count + spacing * (count - 1))
                anchors.horizontalCenter: parent.horizontalCenter
                interactive: false
                snapMode: ListView.SnapToItem

                model: processLogic.processModel
                delegate: processViewComponent.nodeCompoent

                spacing: 20

                displaced: Transition {
                    NumberAnimation {
                        properties: "x,y"
                        easing.type: Easing.OutQuad
                    }
                }
                add: Transition {
                    PropertyAnimation {
                        property: "opacity"
                        from: 0
                        to: 1
                        duration: 200
                    }
                }
                remove: Transition {
                    PropertyAnimation {
                        property: "opacity"
                        from: 1
                        to: 0
                        duration: 200
                    }
                }

                onCountChanged: {
                    if (count === 0) {
                        processLogic.resetCurrentNodeIndex()
                    } else {

                        if (processLogic.isFocusEnd && processLogic.selectedNodeList.length === 0) {
                            listView.itemAtIndex(count - 1).mockClicked()
                        }
                    }
                }
            }

            //框选线
            Canvas {

                id: canvas
                width: flickable.contentWidth
                height: flickable.contentHeight
                renderTarget: Canvas.FramebufferObject

                property real lastX
                property real lastY
                property bool isClear: false
                onPaint: {

                    var ctx = getContext('2d')

                    if (!isClear) {

                        ctx.reset()
                        ctx.lineWidth = 2

                        ctx.setLineDash([4, 2])
                        ctx.strokeStyle = "#e91e63"
                        ctx.beginPath()

                        ctx.moveTo(lastX, lastY)

                        ctx.rect(lastX, lastY, area.mouseX - lastX, area.mouseY - lastY)
                        ctx.stroke()
                    } else
                        ctx.reset()
                }
            }
        }

        ProcessViewComponent {
            id: processViewComponent
        }

        Component.onCompleted: processLogic.processView = Qt.binding(function () {
            return listView
        })
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:0.25}
}
##^##*/

