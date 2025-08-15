import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 6.2
import HcsciStyle

//配置界面按钮
Rectangle {

    width: 648
    height: 80

    color: Constants.globalBackground
    property alias runBtn: runBtn
    property alias simulationBtn: simulationBtn

    property alias connectionStatus: connectionStatus

    property alias saveBtn: saveBtn
    property alias returnBtn: returnBtn

    property alias cusComboBox: cusComboBox
    property alias addBtn: addBtn
    property alias deletBtn: deletBtn

    property color borderColor: "#d3299a"
    property int borderWidth: 3

    property bool runBtnBorder: false

    property bool simulationBtnBorder: false

    Item {

        id: processLogo
        width: parent.width * 2 / 3
        height: parent.height

        //临时功能
        Row {

            height: parent.height
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            spacing: 10

            CusComboBox {
                id: cusComboBox

                textRole: "name"
                valueRole: "value"

                width: 240
                height: 40
                editable: true

                anchors.verticalCenter: parent.verticalCenter
            }

            Button {
                id: addBtn
                width: 60
                height: 40
                text: "添加"
                anchors.verticalCenter: parent.verticalCenter
            }

            Button {
                id: deletBtn
                width: 60
                height: 40
                text: "删除"
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    ColumnLayout {
        id: columnSLayout
        width: parent.width / 3
        anchors.left: processLogo.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: 1

        //操作按钮
        RowLayout {
            height: 40
            Layout.fillWidth: true
            Layout.maximumHeight: 40

            spacing: 10

            Layout.margins: 10

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "transparent"
                border.color: "transparent"
                border.width: borderWidth
                CusRoundButton {
                    id: connectionStatus
                    width: 30
                    height: 30
                    checkable: false
                    anchors.centerIn: parent
                }
            }

            Rectangle {

                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "transparent"
                border.color: "transparent"
                border.width: borderWidth
                Button {
                    width: parent.width - parent.border.width * 2
                    height: parent.height
                    text: "台面"
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "transparent"
                border.color: simulationBtnBorder && !simulationBtn.enabled ? borderColor : "transparent"
                border.width: 3
                Button {
                    id: simulationBtn
                    width: parent.width - parent.border.width * 2
                    height: parent.height
                    anchors.centerIn: parent
                    text: "模拟"
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "transparent"
                border.color: runBtnBorder && !runBtn.enabled ? borderColor : "transparent"
                border.width: 3
                Button {
                    id: runBtn
                    width: parent.width - parent.border.width * 2
                    height: parent.height
                    anchors.centerIn: parent
                    text: "运行"
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "transparent"
                border.color: "transparent"
                border.width: borderWidth
                Button {
                    id: saveBtn
                    width: parent.width - parent.border.width * 2
                    height: parent.height
                    text: "保存"
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "transparent"
                border.color: "transparent"
                border.width: borderWidth
                Button {
                    id: returnBtn
                    width: parent.width - parent.border.width * 2
                    height: parent.height
                    text: "返回"
                }
            }
        }
    }
}
