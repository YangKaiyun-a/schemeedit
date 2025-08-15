import QtQuick 2.15
import "./Form"
import HcsciStyle

CusContentView {
    _text: "子流程"

    ActionComponent {
        anchors.top: _button.bottom
        width: parent.width
        height: parent.height - _button.height
        Component.onCompleted: {
            _model.append(processLogic.getGroupActionLists())
        }
    }
}
