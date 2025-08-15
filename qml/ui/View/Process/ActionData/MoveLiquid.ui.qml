import QtQuick 2.15
import HcsciStyle 1.0
import QtQuick.Layouts 6.2
import QtQuick.Controls 6.2

Rectangle {
    id: root
    width: 680
    implicitHeight: 1000
    property int _aroundSpacing: 10
    //文本高度
    RowLayout {
        width: root.width

        TextBox {
            Layout.fillWidth: true
            Layout.maximumWidth: root.width / 4
            Layout.leftMargin: _aroundSpacing
            _text: "Tip数量"
            _itemSpacing: 10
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
        y: 98

        width: parent.width

        TextBox {
            id: asprite
            Layout.fillWidth: true
            Layout.leftMargin: _aroundSpacing
            _text: "吸液位置"
            state: "comboBox"
            _itemSpacing: 12
        }

        ComboBox {
            Layout.fillWidth: true
            Layout.maximumHeight: asprite._textRectHeight
        }

        ComboBox {
            Layout.fillWidth: true
            Layout.maximumHeight: asprite._textRectHeight
            Layout.rightMargin: _aroundSpacing
        }
    }

    RowLayout {
        x: 0
        y: 150
        width: parent.width

        TextBox {
            id: asWay

            Layout.leftMargin: _aroundSpacing
            _text: "吸液方式"
            _itemSpacing: 12
            state: "comboBox"
        }
    }

    RowLayout {
        x: 0
        y: 200
        width: parent.width

        TextBox {
            id: hydrojet
            Layout.fillWidth: true
            Layout.leftMargin: _aroundSpacing
            _text: "喷液位置"
            state: "comboBox"
            _itemSpacing: 12
        }

        ComboBox {
            Layout.fillWidth: true
            Layout.maximumHeight: hydrojet._textRectHeight
        }

        ComboBox {
            Layout.fillWidth: true
            Layout.maximumHeight: hydrojet._textRectHeight
            Layout.rightMargin: _aroundSpacing
        }
    }

    RowLayout {
        x: 0
        y: 250
        width: parent.width

        TextBox {
            id: hyWay

            Layout.leftMargin: _aroundSpacing
            _text: "喷液方式"
            _itemSpacing: 12
            state: "comboBox"
        }
    }

    RowLayout {
        x: 0
        y: 300
        width: parent.width

        TextBox {
            id: noveVolu
            Layout.fillWidth: true
            Layout.leftMargin: _aroundSpacing
            _text: "移液体积"
            _itemSpacing: 12
        }

        TextBox {
            id: noveStrate
            Layout.fillWidth: true
            Layout.leftMargin: root.width / 8
            _text: "移液策略"
            _itemSpacing: 12
            Layout.rightMargin: _aroundSpacing
            state: "comboBox"
        }
    }

    RowLayout {
        x: 0
        y: 350
        width: parent.width

        TextBox {
            id: num

            Layout.leftMargin: _aroundSpacing
            _text: "次数"
            _itemSpacing: 40
        }
    }

    RowLayout {
        x: 0
        y: 440

        CheckBox {
            checked: true
            text: qsTr("吸液前吹打")
            Layout.leftMargin: 10
        }
        CheckBox {
            text: qsTr("喷液后吹打")
            Layout.leftMargin: 100
        }
    }

    RowLayout {
        x: 0
        y: 490

        TextBox {
            id: cdNum

            Layout.leftMargin: _aroundSpacing
            _text: "吹打次数"
            _itemSpacing: 12
        }
    }

    RowLayout {
        x: 0
        y: 540

        TextBox {
            id: cdVolu

            Layout.leftMargin: _aroundSpacing
            _text: "吹打体积"
            _itemSpacing: 12
        }
    }

    RowLayout {
        x: 0
        y: 590

        TextBox {
            id: cdMethod

            Layout.leftMargin: _aroundSpacing
            _text: "吹打方式"
            _itemSpacing: 12
            state: "comboBox"
        }
    }

    RowLayout {
        x: 0
        y: 640

        TextBox {
            id: cdStrate

            Layout.leftMargin: _aroundSpacing
            _text: "吹打策略"
            _itemSpacing: 12
            state: "comboBox"
        }
    }

    RowLayout {
        x: 0
        y: 730
        width: parent.width

        CheckBox {
            checked: true
            text: qsTr("页面探测")
            Layout.leftMargin: 10
        }
        CheckBox {
            text: qsTr("每次喷液后换Tip头")
            Layout.leftMargin: 100
        }
    }

    RowLayout {
        x: 0
        y: 800
        width: parent.width

        TextBox {
            Layout.leftMargin: _aroundSpacing
            Layout.rightMargin: _aroundSpacing
            implicitHeight: 110
            _itemSpacing: 12
            state: "textArea"
            Layout.fillWidth: true
            _text: "动作说明"
        }
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:0.66}
}
##^##*/

