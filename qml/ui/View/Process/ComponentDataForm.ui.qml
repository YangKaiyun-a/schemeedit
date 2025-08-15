

/*
This is a UI file (.ui.qml) that is intended to be edited in Qt Design Studio only.
It is supposed to be strictly declarative and only uses a subset of QML. If you edit
this file manually, you might introduce QML code that is not supported by Qt Design Studio.
Check out https://doc.qt.io/qtcreator/creator-quick-ui-forms.html for details on .ui.qml files.
*/
import QtQuick 2.15
import QtQuick.Controls 2.15

//组件对应的数据
Rectangle {

    id: root
    width: 1920
    height: 1080

    property alias componentData: componentData

    border.width: 1

    Flickable {
        clip: true

        //        contentHeight: componentDataLoader.height
        width: parent.width - root.border.width * 2
        height: parent.height
        anchors.fill: parent
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter

        //居中

        //滚动条
        ScrollIndicator.vertical: ScrollIndicator {}

        //        Loader {
        //            id: componentDataLoader
        //            width: parent.width
        //        }
        GridView {
            id: componentData
            clip: true
            anchors.fill: parent
            //            cellWidth: 45
            //            cellHeight: 45
        }
    }
}

/*##^##
Designer {
    D{i:0;autoSize:true;height:480;width:640}
}
##^##*/

