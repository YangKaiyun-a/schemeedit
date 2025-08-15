import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import HcsciStyle

Item {

    id: root
    height: 480
    width: 648

    property alias _model: model
    property alias _virtualModel: virtualModel

    property int buttonWidth: 100
    property int buttonSpacing: 10

    GridView {
        id: context
        clip: true
        anchors.fill: parent
        leftMargin: 10
        topMargin: 10
        model: virtualModel
        cellHeight: 45
        cellWidth: buttonWidth + buttonSpacing
    }

    DelegateModel {
        id: virtualModel
        model: ListModel {
            id: model
        }

        delegate: NodeButtonComponent {
            id: button
            width: buttonWidth
            height: 35
            text: qsTr(name)
            hoverEnabled: true
            _type: type
            enableShadow: true

            onClicked: {
                //将点击一下名称保存
                processLogic.temporarynNode["e_name"] = e_name
                processLogic.temporarynNode["type"] = type

                closeAllButton()
                button.checked = true
            }
            onDoubleClicked: {
                processLogic.addNodeToPrecss(e_name, type)
            }

            Popup {
                id: pop
                x: button.width
                y: -button.height

                visible: button.hovered ? true : false

                background: Rectangle {
                    radius: 8
                    color: "#757575"
                    opacity: 0.9
                }
                contentItem: Text {
                    text: qsTr(name)
                }
            }

            Connections {
                target: componentManage
                function onCloseAllButton() {
                    button.checked = false
                }
            }
        }
    }
}
