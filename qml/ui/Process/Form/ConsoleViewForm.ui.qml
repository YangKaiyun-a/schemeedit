

/*
This is a UI file (.ui.qml) that is intended to be edited in Qt Design Studio only.
It is supposed to be strictly declarative and only uses a subset of QML. If you edit
this file manually, you might introduce QML code that is not supported by Qt Design Studio.
Check out https://doc.qt.io/qtcreator/creator-quick-ui-forms.html for details on .ui.qml files.
*/
import QtQuick 2.15
import QtQuick.Controls 2.15
import HcsciStyle 1.0

Rectangle {

    id: root
    width: 600
    height: 100

    color: Constants.globalBackground
    property alias consoleColumn: consoleColumn
    property alias stopBtn: stopBtn
    property alias innerLayout: innerLayout
    property alias consoleTab: consoleTab
    property alias consoleClean: consoleClean
    property alias consoleHeader: consoleHeader
    Column {
        id: consoleColumn
        anchors.fill: parent
        spacing: 10
        Rectangle {
            id: consoleHeader
            width: parent.width
            height: 35
            color: Constants.bodyBackground
            border.color: Constants.greyBorder
            border.width: 2

            RoundButton {
                id: consoleClean
                width: 30
                height: 30
                anchors {
                    left: parent.left
                    leftMargin: 10
                }
            }

            Button {
                id: stopBtn
                text: qsTr("停止运行")
                font.pixelSize: 10
                width: 70
                height: 35
                anchors {
                    left: consoleClean.right
                    leftMargin: 10
                }
            }

            Button {
                id: consoleTab
                width: 35
                height: parent.height
                checkable: true
                anchors {
                    right: parent.right
                    rightMargin: 10
                }
            }
        }

        Rectangle {
            id: innerLayout
            border.color: Constants.backBorder
            border.width: 1
            width: parent.width
            height: root.height - consoleHeader.height - consoleColumn.spacing * 3
            color: Constants.bodyDeepBackground
        }
    }
}
