import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import HcsciStyle

CusContentView {
    property alias bar: bar
    property alias flick: flick
    property int buttonHeight: 40

    property int tabButtonWidth: 80

    property int _contentWidth: tabButtonWidth * actionListModel.count

    Flickable {
        id: flick
        width: parent.width
        height: bar.height
        anchors.top: _button.bottom
        contentWidth: parent.width < _contentWidth ? _contentWidth : parent.width
        clip: true
        boundsBehavior: Flickable.StopAtBounds

        TabBar {
            id: bar
            width: flick.contentWidth
            height: buttonHeight

            //设置多少模块
            Repeater {
                id: tarNumRepeater

                model: actionListModel

                TabButton {
                    text: qsTr(name)
                    height: buttonHeight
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

