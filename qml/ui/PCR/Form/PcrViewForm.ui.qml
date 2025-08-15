

/*
This is a UI file (.ui.qml) that is intended to be edited in Qt Design Studio only.
It is supposed to be strictly declarative and only uses a subset of QML. If you edit
this file manually, you might introduce QML code that is not supported by Qt Design Studio.
Check out https://doc.qt.io/qtcreator/creator-quick-ui-forms.html for details on .ui.qml files.
*/
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 6.2
import HcsciStyle 1.0

Item {
    id: root
    width: 1920
    height: 1080

    signal addStep
    signal addPhase

    property alias rowLayout2: rowLayout2
    property alias backBtn: backBtn
    property alias temperatureText: temperatureText
    property alias checkBoxState: checkBoxState
    property alias box2: box2
    property alias box1: box1
    property alias saveBtn: saveBtn
    property alias optionsBtn: optionsBtn
    property alias deleteStepsBtn: deleteStepsBtn
    property alias deletePhaseBtn: deletePhaseBtn

    property string schemeName: ""
    property string instructions: ""

    //默认值
    readonly property real hotguy: 0

    //方案名称和说明
    RowLayout {
        id: rowLayout1
        width: parent.width
        height: 100

        RowLayout {

            Layout.leftMargin: 20
            Layout.rightMargin: 50
            Text {
                Layout.minimumWidth: 150
                text: qsTr("方案名称")
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font: box1.font
                color: Constants.fontLightColor
            }
            Rectangle {
                width: 300
                height: 40
                color: Constants.bodyDeepBackground
                Text {
                    width: parent.width - 10
                    anchors.centerIn: parent
                    text: qsTr(schemeName)
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    font: box1.font
                    color: Constants.fontLightColor
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Text {
                Layout.minimumWidth: 150
                text: qsTr("说明")
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font: box1.font
                color: Constants.fontLightColor
            }
            Rectangle {
                Layout.fillWidth: true
                Layout.rightMargin: 20
                height: 40
                color: Constants.bodyDeepBackground
                Text {
                    width: parent.width - 10
                    anchors.centerIn: parent
                    text: qsTr(instructions)
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    font: box1.font
                    color: Constants.fontLightColor
                }
            }
        }

        CusButton {
            id: backBtn
            width: Constants.buttonWidth
            height: Constants.buttonHeight
            Layout.rightMargin: 20
            text: "返回"
        }
    }

    //参数和按钮
    Item {

        id: rowLayout2
        width: parent.width
        height: 100
        anchors.top: rowLayout1.bottom

        Row {
            id: row1

            anchors.left: rowLayout2.left
            anchors.leftMargin: 50
            spacing: 20

            Row {

                Text {
                    width: 100
                    text: qsTr("热盖温度(℃)")
                    anchors.verticalCenter: parent.verticalCenter
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    font: box1.font
                    color: Constants.fontLightColor
                }
                TextField {
                    id: temperatureText
                    focus: true
                    width: 50
                    font: box1.font
                    validator: IntValidator {
                        bottom: 0
                        top: 200
                    }
                    //默认0
                    text: hotguy
                }
            }

            Row {
                id: row2
                CheckBox {
                    id: checkBoxState
                }

                Text {
                    text: qsTr("不需要热盖")
                    font: box1.font
                    anchors.verticalCenter: parent.verticalCenter
                    color: Constants.fontLightColor
                }
            }
        }

        Row {
            spacing: 10

            anchors.right: rowLayout2.right
            anchors.rightMargin: 50

            CusComboBox {
                id: box1
                displayText: "增加阶段"
                model: ListModel {
                    ListElement {
                        name: "之前"
                    }
                    ListElement {
                        name: "之后"
                    }
                }
            }
            CusComboBox {
                id: box2
                displayText: "增加步骤"
                model: ListModel {
                    ListElement {
                        name: "之前"
                    }
                    ListElement {
                        name: "之后"
                    }
                }
            }

            CusButton {
                id: deletePhaseBtn
                width: Constants.buttonWidth
                height: Constants.buttonHeight
                text: "删除阶段"
            }
            CusButton {
                id: deleteStepsBtn
                width: Constants.buttonWidth
                height: Constants.buttonHeight
                text: "删除步骤"
            }
            CusButton {
                id: optionsBtn
                width: Constants.buttonWidth
                height: Constants.buttonHeight
                text: "选项"
            }
            CusButton {
                id: saveBtn
                width: Constants.buttonWidth
                height: Constants.buttonHeight
                text: "保存"
            }
        }
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:0.5}
}
##^##*/

