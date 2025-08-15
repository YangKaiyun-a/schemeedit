import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.Material
import QtQuick.Controls.Material.impl

ComboBox {
    id: control

    //可以被鼠标选择
    selectTextByMouse: true

    property int controlMaxHeight: 600

    property string _placeholderText: ""

    //自定义的显示数据
    contentItem: T.TextField {
        padding: 6
        leftPadding: control.editable ? 2 : control.mirrored ? 0 : 12
        rightPadding: control.editable ? 2 : control.mirrored ? 12 : 0

        text: control.editable ? control.editText : control.displayText

        enabled: control.editable
        autoScroll: control.editable
        readOnly: control.down
        inputMethodHints: control.inputMethodHints
        validator: control.validator
        selectByMouse: control.selectTextByMouse

        font: control.font
        color: control.editable ? Constants.fontLightColor : "black"
        selectionColor: control.Material.accentColor
        selectedTextColor: "white"
        verticalAlignment: Text.AlignVCenter

        cursorDelegate: CursorDelegate {}

        placeholderText: _placeholderText
    }

    popup {
        x: 0
        y: control.height
        width: control.width

        height: Math.min(control.controlMaxHeight, combocontrollistView.contentHeight)
        contentItem: ListView {
            id: combocontrollistView
            clip: true
            cacheBuffer: 40
            implicitHeight: contentHeight
            model: control.delegateModel
            currentIndex: control.highlightedIndex
            highlightMoveDuration: 0

            Rectangle {
                z: 10
                width: parent.width
                height: parent.height
                color: "transparent"
            }
            ScrollBar.vertical: ScrollBar {
                width: 9
                policy: combocontrollistView.contentHeight > control.controlMaxHeight ? ScrollBar.AlwaysOn : ScrollBar.AlwaysOff
            }
        }
    }
}
