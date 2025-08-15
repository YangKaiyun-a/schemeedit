import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Templates 2.15 as T

T.ComboBox {
    id: control

    implicitWidth: 200
    implicitHeight: 80

    property color _bgColor: "#ffffff"
    model: ["First", "Second", "Third"]

    rightPadding: 4

    delegate: ItemDelegate {
        id: itemDelegate
        width: control.width
        height: control.height
        contentItem: Text {
            text: modelData
            color: itemDelegate.hovered ? "#ffffff" : "#000000"
            font: control.font

            //elide文字超过范围右侧用省略号代替
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignLeft
        }

        background: Rectangle {
            color: itemDelegate.hovered ? "#858585" : _bgColor
        }

        highlighted: control.highlightedIndex === index

        required property int index
        required property var modelData
    }
    indicator: Canvas {
        id: canvas

        anchors.right: control.right
        anchors.rightMargin: control.rightPadding
        anchors.verticalCenter: parent.verticalCenter
        width: 12
        height: 8
        contextType: "2d"

        Connections {
            target: control
            function onPressedChanged() {
                canvas.requestPaint()
            }
        }

        onPaint: {
            context.reset()
            context.moveTo(0, 0)
            context.lineTo(width, 0)
            context.lineTo(width / 2, height)
            context.closePath()
            context.fillStyle = control.pressed ? "#858585" : "#000000"
            context.fill()
        }
    }

    contentItem: Text {
        leftPadding: 10
        rightPadding: control.indicator.width + control.spacing

        text: control.displayText
        font: control.font
        color: "#000000"
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Rectangle {
        implicitWidth: 120
        implicitHeight: 40
        border.color: "#000000"
        border.width: control.visualFocus ? 2 : 1
        color: _bgColor
        radius: 0
    }

    popup: Popup {
        y: control.height - 1
        width: control.width
        implicitHeight: contentItem.implicitHeight
        padding: 1
        leftMargin: 0

        contentItem: ListView {
            clip: true
            implicitHeight: contentHeight
            model: control.popup.visible ? control.delegateModel : null
            currentIndex: control.highlightedIndex

            ScrollIndicator.vertical: ScrollIndicator {}
        }

        background: Rectangle {
            border.width: 1
        }
    }
}

/*##^##
Designer {
    D{i:0;autoSize:true;formeditorZoom:2;height:480;width:640}
}
##^##*/

