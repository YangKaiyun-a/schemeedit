import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import HcsciStyle

CusContentView {
    property alias _bar: bar
    property alias _flick: flick

    property int buttonHeight: 40

    Flickable {
        id: flick
        width: parent.width
        height: bar.height
        anchors.top: _button.bottom
        contentWidth: parent.width < 200 ? 200 : parent.width
        clip: true
        boundsBehavior: Flickable.StopAtBounds

        TabBar {
            id: bar
            width: flick.contentWidth
            height: buttonHeight

            TabButton {
                text: qsTr("配置")
                height: buttonHeight
            }

            TabButton {
                text: qsTr("其他")
                height: buttonHeight
            }
        }
    }
}
