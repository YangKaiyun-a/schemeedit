

/*
This is a UI file (.ui.qml) that is intended to be edited in Qt Design Studio only.
It is supposed to be strictly declarative and only uses a subset of QML. If you edit
this file manually, you might introduce QML code that is not supported by Qt Design Studio.
Check out https://doc.qt.io/qtcreator/creator-quick-ui-forms.html for details on .ui.qml files.
*/
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 6.2

Item {
    id: root
    width: 1920
    height: 1080
    property alias actionBtn: actionBtn
    property alias liquidBtn: liquidBtn
    property alias consumableBtn: consumableBtn
    property alias layoutBtn: layoutBtn
    property alias tableBtn: tableBtn
    property alias processBtn: processBtn
    property alias pcrBtn: pcrBtn
    property alias strategyBtn: strategyBtn

    Grid {
        anchors.verticalCenter: parent.verticalCenter
        spacing: 60
        anchors.horizontalCenter: parent.horizontalCenter
        rows: 2
        //        columns: 2
        Button {
            id: tableBtn
            width: 326
            height: 226
            text: "台面编辑器"
            autoExclusive: true
            checkable: true
            checked: false
        }
        Button {
            id: layoutBtn
            width: 326
            height: 226
            text: "布局编辑器"
            autoExclusive: true
            checkable: true
            checked: false
        }

        Button {
            id: consumableBtn
            width: 326
            height: 226
            text: "耗材库"
            autoExclusive: true
            checkable: true
            checked: false
        }

        Button {
            id: processBtn
            width: 326
            height: 226
            text: "流程编辑器"
            autoExclusive: true
            checkable: true
            checked: false
        }
        Button {
            id: pcrBtn
            width: 326
            height: 226
            text: "PCR程序编辑器"
            autoExclusive: true
            checkable: true
            checked: false
        }
        Button {
            id: strategyBtn
            width: 326
            height: 226
            text: "策略编辑器"
            autoExclusive: true
            checkable: true
            checked: false
        }
        Button {
            id: liquidBtn
            width: 326
            height: 226
            text: "液体库"
            autoExclusive: true
            checkable: true
            checked: false
        }
        Button {
            id: actionBtn
            width: 326
            height: 226
            text: "动作编辑器（TBD）"
            autoExclusive: true
            checkable: true
            checked: false
        }
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:0.5}
}
##^##*/

