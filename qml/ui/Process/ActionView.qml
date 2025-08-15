import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts
import "./Form"

ActionViewForm {

    _text: "动作"

    ListModel {
        id: actionListModel

        Component.onCompleted: {
            actionListModel.clear()
            actionListModel.append(processLogic.getModuleContent())
        }
    }

    StackLayout {
        width: parent.width
        currentIndex: bar.currentIndex
        height: parent.height - flick.y
        anchors.top: flick.bottom

        //设置多少模块
        Repeater {
            id: actionNumRepeater

            model: actionListModel

            ActionComponent {
                Component.onCompleted: {
                    _model.append(processLogic.getModule(moduleType))
                }
            }
        }
    }
}

/*##^##
Designer {
    D{i:0;autoSize:true;height:480;width:640}
}
##^##*/

