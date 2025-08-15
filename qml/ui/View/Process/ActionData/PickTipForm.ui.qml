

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
import Model.Data 1.0

Rectangle {
    id: root
    width: 680
    height: 1080
    border.width: 1
    color: "#ffffff"

    property int _aroundSpacing: 10

    RowLayout {
        width: root.width

        TextBox {
            Layout.fillWidth: true
            Layout.maximumWidth: root.width / 4
            Layout.leftMargin: _aroundSpacing
            _text: "Tip数量"
            _itemSpacing: 12
        }

        TextBox {
            Layout.fillWidth: true
            state: "comboBox"
            Layout.maximumWidth: root.width / 3
            _text: "Tip规格"
            _model: ["200uL", "1000uL"]
        }

        TextBox {
            Layout.fillWidth: true
            state: "comboBox"
            Layout.maximumWidth: root.width * 4 / 9
            Layout.rightMargin: _aroundSpacing
            _text: "Tip板块"
            _model: ["200uL Tip1", "200uL Tip2", "200uL Tip3"]
        }
    }

    RowLayout {
        x: 0
        y: 86
        width: root.width
        TextBox {
            Layout.fillWidth: true
            Layout.maximumWidth: root.width * 2 / 9
            Layout.leftMargin: _aroundSpacing
            _text: "次数"
            _itemSpacing: 33
        }
    }
    TextBox {
        x: _aroundSpacing
        y: 172
        state: "textArea"
        width: root.width - _aroundSpacing * 2
        height: 220
        _text: "动作名称"
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:0.75;width:680}
}
##^##*/

