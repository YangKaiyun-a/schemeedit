import QtQuick
import QtQuick.Dialogs
import QtQuick.Controls

Dialog {
    id: cusDialog
    closePolicy: Popup.NoAutoClose

    property string message: ""

    property bool onlyConfirm: false

    background: Rectangle {
        opacity: 0
    }

    contentItem: Rectangle {
        id: background
        radius: 6
        color: Constants.bodyBackground
        border.width: 1
        border.color: Constants.backBorder
        Column {
            anchors.fill: parent

            Text {
                id: warningText
                width: parent.width
                height: parent.height * 2 / 3
                text: qsTr(message)
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font.pixelSize: 16
                color: Constants.fontLightColor
            }

            Row {
                id: row
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 200
                height: parent.height / 3

                CusButton {
                    id: loginBtn
                    width: 100
                    height: 40
                    text: "确认"
                    font.pixelSize: 14
                    onClicked: cusDialog.accept()
                }

                CusButton {
                    id: cancelBtn
                    width: 100
                    height: 40
                    visible: onlyConfirm ? false : true
                    text: "取消"
                    font.pixelSize: 14
                    onClicked: cusDialog.rejected()
                }
            }
        }
    }
}
