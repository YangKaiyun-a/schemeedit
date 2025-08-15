

/*
This is a UI file (.ui.qml) that is intended to be edited in Qt Design Studio only.
It is supposed to be strictly declarative and only uses a subset of QML. If you edit
this file manually, you might introduce QML code that is not supported by Qt Design Studio.
Check out https://doc.qt.io/qtcreator/creator-quick-ui-forms.html for details on .ui.qml files.
*/
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts
import HcsciStyle 1.0

Rectangle {
    width: 1920
    height: 1080
    color: Constants.bodyBackground
    property alias stackMenuRect: stackMenuRect
    property alias adminHeadForm: adminHeadForm
    property alias stackPageLoader: stackPageLoader
    property alias actionEditStack: actionEditStack
    property alias liquidEditStack: liquidEditStack
    property alias strategyEditStack: strategyEditStack
    property alias pcrEditStack: pcrEditStack
    property alias processEditStack: processEditStack
    property alias materialEditStack: materialEditStack
    property alias tableEditStack: tableEditStack
    property alias layoutEditStack: layoutEditStack
    property alias homeStack: homeStack
    property alias stackColum: stackColum

    Column {
        anchors.fill: parent

        AdminHeadForm {
            id: adminHeadForm
            width: parent.width
            height: 60
        }

        Row {

            width: parent.width
            height: parent.height - adminHeadForm.height

            //左侧菜单栏
            Rectangle {
                id: stackMenuRect
                width: 260
                height: parent.height + border.width
                color: Constants.bodyDeepBackground
                border.color: Constants.greyBorder
                border.width: 1

                Column {
                    id: stackColum
                    anchors.fill: parent

                    spacing: 5

                    signal closeAllRect

                    CusxClickIconText {
                        id: homeStack
                        width: parent.width - stackMenuRect.border.width * 2
                        height: 50
                        anchors.horizontalCenter: parent.horizontalCenter
                        _textName: "首页"
                        autoExclusive: true
                    }
                    CusxClickIconText {
                        id: layoutEditStack
                        width: parent.width - stackMenuRect.border.width * 2
                        height: 50
                        anchors.horizontalCenter: parent.horizontalCenter
                        _textName: "布局编辑器"
                        autoExclusive: true
                    }
                    CusxClickIconText {
                        id: tableEditStack
                        width: parent.width - stackMenuRect.border.width * 2
                        height: 50
                        anchors.horizontalCenter: parent.horizontalCenter
                        _textName: "台面编辑器"
                        autoExclusive: true
                    }
                    CusxClickIconText {
                        id: materialEditStack
                        width: parent.width - stackMenuRect.border.width * 2
                        height: 50
                        anchors.horizontalCenter: parent.horizontalCenter
                        _textName: "耗材库"
                        autoExclusive: true
                    }
                    CusxClickIconText {
                        id: processEditStack
                        width: parent.width - stackMenuRect.border.width * 2
                        height: 50
                        anchors.horizontalCenter: parent.horizontalCenter
                        _textName: "流程编辑器"
                        autoExclusive: true
                    }
                    CusxClickIconText {
                        id: pcrEditStack
                        width: parent.width - stackMenuRect.border.width * 2
                        height: 50
                        anchors.horizontalCenter: parent.horizontalCenter
                        _textName: "PCR编辑器"
                        autoExclusive: true
                    }
                    CusxClickIconText {
                        id: strategyEditStack
                        width: parent.width - stackMenuRect.border.width * 2
                        height: 50
                        anchors.horizontalCenter: parent.horizontalCenter
                        _textName: "策略编辑器"
                        autoExclusive: true
                    }
                    CusxClickIconText {
                        id: liquidEditStack
                        width: parent.width - stackMenuRect.border.width * 2
                        height: 50
                        anchors.horizontalCenter: parent.horizontalCenter
                        _textName: "液体库"
                        autoExclusive: true
                    }
                    CusxClickIconText {
                        id: actionEditStack
                        width: parent.width - stackMenuRect.border.width * 2
                        height: 50
                        anchors.horizontalCenter: parent.horizontalCenter
                        _textName: "动作编辑器"
                        autoExclusive: true
                    }
                }
            }

            //每个按钮对应的页面
            Loader {
                id: stackPageLoader
                width: parent.width - stackMenuRect.width
                height: parent.height
            }
        }
    }
}
