import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Universal

Button {

    id: control

    property int fontPix: 14
    property url _icon
    property string _textName: ""

    checkable: true

    background: Rectangle {

        color: control.hovered ? Constants.stackHoverColor : (control.checked ? Constants.stackClickedColor : Constants.bodyDeepBackground)

        Row {
            width: parent.width - 30
            height: parent.height
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 10

            Button {
                id: iconBtn
                width: 20
                height: 20
                text: "图标"
                anchors.verticalCenter: parent.verticalCenter
            }
            Text {
                text: qsTr(_textName)
                elide: Text.ElideRight
                font.pixelSize: fontPix
                font.bold: true
                width: parent.width - iconBtn.width - parent.spacing
                color: checked ? Constants.stackClickedFontColor : Constants.fontLightColor
                height: parent.height
                anchors.verticalCenter: parent.verticalCenter
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
            }
        }
    }
}
