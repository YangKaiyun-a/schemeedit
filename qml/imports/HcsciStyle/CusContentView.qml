import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {

    id: root
    width: 680
    height: 480
    color: Constants.bodyBackground

    property alias _button: button

    property string _text: "名称"

    Button {
        id: button
        width: parent.width - root.border.width * 2
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: root.top
        anchors.topMargin: root.border.width
        height: 42
        hoverEnabled: true

        background: Rectangle {
            anchors.fill: parent
            gradient: Constants.hearGradientColor

            Text {
                anchors.fill: parent
                text: qsTr(_text)
                font.pixelSize: 14
                color: Constants.fontLightColor
                horizontalAlignment: Text.AlignLeft
                leftPadding: 20
                verticalAlignment: Text.AlignVCenter
            }
        }
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:0.9}
}
##^##*/

