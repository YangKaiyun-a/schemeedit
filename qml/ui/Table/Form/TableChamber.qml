import QtQuick
import QtQuick.Layouts
import HcsciStyle

Item {

    id: tableChamber
    property int _radius: 0

    property string _text: "腔室1"

    property alias tableChamberCanvas: tableChamberCanvas

    ColumnLayout {
        anchors.fill: parent
        spacing: 0
        Rectangle {
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.maximumHeight: 40
            color: "#7c4f4f"
            radius: _rect.radius
            gradient: Constants.chamberheadGradientColor

            Text {
                text: qsTr(_text)
                anchors.fill: parent
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                color: Constants.fontLightColor
                font.bold: true
                font.pixelSize: 16
            }
        }

        Item {
            Layout.fillHeight: true
            Layout.fillWidth: true
            TableGridView {
                width: parent.width - 40
                height: parent.height - 40
                anchors.centerIn: parent
            }
        }
    }

    Canvas {

        id: tableChamberCanvas
        anchors.fill: parent
        renderTarget: Canvas.FramebufferObject

        onPaint: {

            //如果是最后的元素不绘制
            if (index === chamberRepeater.count - 1)
                return

            var ctx = getContext('2d')
            ctx.reset()
            ctx.lineWidth = 3
            ctx.strokeStyle = Constants.greyBorder
            ctx.beginPath()
            ctx.moveTo(tableChamber.width, 0)
            ctx.lineTo(tableChamber.width, tableChamber.height)
            ctx.stroke()
        }
    }
}
