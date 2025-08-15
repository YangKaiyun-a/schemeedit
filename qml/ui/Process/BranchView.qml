import QtQuick 2.15
import QtQuick.Layouts
import DataTable
import "./Form"

ConfigViewForm {
    _text: "分支,配置"

    StackLayout {
        width: parent.width
        currentIndex: _bar.currentIndex
        height: parent.height - _flick.y
        anchors.top: _flick.bottom

        ActionComponent {
            Component.onCompleted: {
                _model.append(processLogic.getConfigModule())
                _model.append(processLogic.getModule(NodeTable.Run))
            }
        }

        ActionComponent {
            Component.onCompleted: {
                _model.append(processLogic.getModule(NodeTable.Ohter))
            }
        }
    }
}
