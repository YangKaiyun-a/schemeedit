

/*
This is a UI file (.ui.qml) that is intended to be edited in Qt Design Studio only.
It is supposed to be strictly declarative and only uses a subset of QML. If you edit
this file manually, you might introduce QML code that is not supported by Qt Design Studio.
Check out https://doc.qt.io/qtcreator/creator-quick-ui-forms.html for details on .ui.qml files.
*/
import QtQuick 2.15
import QtQuick.Controls 2.15
import HcsciStyle 1.0
import QtQuick.Layouts
import QtQuick.Controls.Universal

Rectangle {

    property alias userArea: userArea
    property alias returnArea: returnArea
    property alias settingArea: settingArea
    property string _userName: "admin"

    width: 680
    height: 80
    color: "#000000"
    gradient: Constants.adminHeadGradientColor

    Item {
        id: logoItem
        width: parent.width - adminSettingRow.width
        height: parent.height
    }

    //操作按钮
    Row {
        id: adminSettingRow
        height: parent.height
        anchors.right: parent.right
        spacing: 1

        Item {
            width: 120
            height: 50
            anchors.verticalCenter: parent.verticalCenter
            Button {
                id: userIcon
                width: 30
                height: 30
                text: "图标"
                anchors.verticalCenter: parent.verticalCenter
            }
            Text {
                id: userName
                width: parent.width - userIcon.width
                height: parent.height
                anchors.left: userIcon.right
                color: Constants.fontLightColor
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: qsTr(_userName)
            }

            MouseArea {
                id: userArea
                anchors.fill: parent
            }
        }

        Item {
            width: 120
            height: 50
            anchors.verticalCenter: parent.verticalCenter
            Button {
                id: settingIcon
                width: 30
                height: 30
                text: "图标"
                anchors.verticalCenter: parent.verticalCenter
            }
            Text {
                width: parent.width - settingIcon.width
                height: parent.height
                anchors.left: settingIcon.right
                color: Constants.fontLightColor
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: qsTr("设置")
            }
            MouseArea {
                id: settingArea
                anchors.fill: parent
            }
        }

        Item {
            width: 120
            height: 50
            anchors.verticalCenter: parent.verticalCenter
            Button {
                id: returnIcon
                width: 30
                height: 30
                text: "图标"
                anchors.verticalCenter: parent.verticalCenter
            }
            Text {
                width: parent.width - returnIcon.width
                height: parent.height
                anchors.left: returnIcon.right
                color: Constants.fontLightColor
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: qsTr("退出")
            }
            MouseArea {
                id: returnArea
                anchors.fill: parent
            }
        }
    }
}
