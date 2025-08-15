import QtQuick
import QtQuick.Layouts
import HcsciStyle

CusContentView {

    id: root

    width: 680
    height: 480

    property int _spacing: 10

    property int fontsize: 14

    property int _nameWidth: root.width * 2 / 5
    property int _valueWidth: root.width * 3 / 5 - _spacing * 3

    property string _name: ""
    property string _tableName: ""
    property string _flux: ""
    property string _creator: ""
    property string _createTime: ""
    property string _modifier: ""
    property string _modificationTime: ""
    property string _desc: ""
    property color fontColor: "#ffffff"

    Column {
        id: column
        width: parent.width
        height: parent.height - _button.height
        anchors.top: _button.bottom
        anchors.topMargin: 20
        spacing: 20

        Row {
            id: row
            width: parent.width
            spacing: _spacing

            Text {
                text: qsTr("流程名称:")
                font.pixelSize: fontsize
                color: fontColor
                width: _nameWidth
                horizontalAlignment: Text.AlignRight
                verticalAlignment: Text.AlignVCenter
            }

            Text {
                text: qsTr(_name)
                font.pixelSize: fontsize
                color: fontColor
                width: _valueWidth
                height: parent.height
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
            }
        }

        Row {
            width: parent.width
            spacing: _spacing

            Text {
                text: qsTr("台      面:")
                font.pixelSize: fontsize
                color: fontColor
                width: _nameWidth
                horizontalAlignment: Text.AlignRight
                verticalAlignment: Text.AlignVCenter
            }

            Text {
                text: qsTr(_tableName)
                font.pixelSize: fontsize
                color: fontColor
                width: _valueWidth
                height: parent.height
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
            }
        }

        Row {
            width: parent.width
            spacing: _spacing
            Text {
                text: qsTr("通      量:")
                font.pixelSize: fontsize
                color: fontColor
                width: _nameWidth
                horizontalAlignment: Text.AlignRight
                verticalAlignment: Text.AlignVCenter
            }

            Text {
                text: qsTr(_flux)
                font.pixelSize: fontsize
                color: fontColor
                width: _valueWidth
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
            }
        }

        Row {
            width: parent.width
            spacing: _spacing
            Text {
                text: qsTr("创  建 人:")
                font.pixelSize: fontsize
                color: fontColor
                width: _nameWidth
                horizontalAlignment: Text.AlignRight
                verticalAlignment: Text.AlignVCenter
            }

            Text {
                text: qsTr(_creator)
                font.pixelSize: fontsize
                color: fontColor
                width: _valueWidth
                height: parent.height
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
            }
        }

        Row {
            width: parent.width
            spacing: _spacing

            Text {
                text: qsTr("创建时间:")
                font.pixelSize: fontsize
                color: fontColor
                width: _nameWidth
                horizontalAlignment: Text.AlignRight
                verticalAlignment: Text.AlignVCenter
            }

            Text {
                text: qsTr(_createTime)
                font.pixelSize: fontsize
                color: fontColor
                width: _valueWidth
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
            }
        }

        Row {
            width: parent.width
            spacing: _spacing

            Text {
                text: qsTr("最后修改人:")
                font.pixelSize: fontsize
                color: fontColor
                width: _nameWidth
                horizontalAlignment: Text.AlignRight
                verticalAlignment: Text.AlignVCenter
            }

            Text {
                text: qsTr(_modifier)
                font.pixelSize: fontsize
                color: fontColor
                width: _valueWidth
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
            }
        }

        Row {
            width: parent.width
            spacing: _spacing

            Text {
                text: qsTr("最后修改时间:")
                font.pixelSize: fontsize
                color: fontColor
                width: _nameWidth
                horizontalAlignment: Text.AlignRight
                verticalAlignment: Text.AlignVCenter
            }

            Text {
                text: qsTr(_modificationTime)
                font.pixelSize: fontsize
                color: fontColor
                width: _valueWidth
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
            }
        }

        Row {
            width: parent.width
            spacing: _spacing

            Text {
                text: qsTr("说      明:")
                font.pixelSize: fontsize
                color: fontColor
                width: _nameWidth
                horizontalAlignment: Text.AlignRight
                verticalAlignment: Text.AlignTop
            }

            Text {
                text: qsTr(_desc)
                font.pixelSize: fontsize
                color: fontColor
                width: _valueWidth
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignTop
                wrapMode: Text.WrapAnywhere
            }
        }
    }
}
