import QtQuick
import QtQuick.Controls
import Model
import QtQuick.Controls.Universal
import HcsciStyle

Item {

    id: root

    property var headerList: []
    property var contentList: []
    property int columnsWidth: 100
    property int headerHeight: 40
    property int rowsHeight: 40
    property int headerTextSize: 13

    property int textSize: 11
    property string textFontFamily: "微软雅黑"

    property color textColor: Constants.fontLightColor

    property StrategyModel strategyModel

    property int tempIndex: -1

    //外部弹窗
    property CusDialog cusDialog

    property var shakeModes: [{
            "text": "逆时针",
            "value": 0
        }, {
            "text": "顺时针",
            "value": 1
        }, {
            "text": "上左下右",
            "value": 2
        }, {
            "text": "上右下左",
            "value": 3
        }, {
            "text": "上下",
            "value": 4
        }, {
            "text": "左右",
            "value": 5
        }]

    property var shakeIsHeats: [{
            "text": "不加热",
            "value": 0
        }, {
            "text": "加热",
            "value": 1
        }]

    property var shakePlans: [{
            "text": "加热振荡一起",
            "value": "加热振荡一起"
        }, {
            "text": "只加热",
            "value": "只加热"
        }, {
            "text": "只振荡",
            "value": "只振荡"
        }]

    Column {

        anchors.fill: parent

        ListView {
            id: listView
            clip: true
            width: parent.width
            height: parent.height - btnMenu.height

            model: root.strategyModel
            header: headerView
            delegate: listDelegate

            headerPositioning: ListView.OverlayHeader

            flickableDirection: Flickable.AutoFlickDirection
            contentWidth: headerList.length * columnsWidth

            boundsMovement: Flickable.StopAtBounds
            boundsBehavior: Flickable.DragAndOvershootBounds

            move: Transition {
                NumberAnimation {
                    properties: "x,y"
                    duration: 1000
                }
            }
        }

        Item {
            id: btnMenu
            width: parent.width
            height: rowsHeight

            Row {
                anchors.centerIn: parent

                Button {
                    width: 90
                    height: 30
                    text: "新增"
                    onClicked: {
                        var data = {}
                        data[contentList[1]] = 0
                        strategyModel.insert(strategyModel.count() - 1, data)
                        listView.positionViewAtEnd()
                    }
                }
            }
        }
    }

    //设置弹窗信号
    Connections {
        target: cusDialog
        function onAccepted() {
            listView.model.remove(tempIndex)
            tempIndex = -1
            cusDialog.close()
        }
        function onRejected() {
            tempIndex = -1
            cusDialog.close()
        }
    }

    Component {
        id: headerView
        Rectangle {
            width: listView.width
            height: headerHeight
            border.width: 1
            border.color: Constants.tableHeadBorderColor
            color: Constants.tableHeadbgColor
            z: 15

            Row {

                Item {
                    width: 100
                    height: headerHeight

                    Text {
                        width: parent.width - 6
                        height: parent.height
                        text: qsTr("序号")
                        color: Constants.fontLightColor
                        font.bold: true
                        elide: Text.ElideRight
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            parent.forceActiveFocus()
                        }
                    }
                }

                Repeater {
                    id: headerRepeater
                    model: headerList.length

                    Item {
                        width: (listView.width - 300) / headerList.length
                        height: headerHeight

                        Text {
                            width: parent.width - 6
                            height: parent.height
                            text: qsTr(headerList[index])
                            color: Constants.fontLightColor
                            font.bold: true
                            elide: Text.ElideRight
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                parent.forceActiveFocus()
                            }
                        }
                    }
                }

                Item {
                    width: 200
                    height: headerHeight

                    Text {
                        width: parent.width - 6
                        height: parent.height
                        text: qsTr("操作")
                        font.bold: true
                        color: Constants.fontLightColor
                        elide: Text.ElideRight
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }
        }
    }

    Component {
        id: listDelegate
        Rectangle {
            id: delegateRect
            width: listView.width
            height: rowsHeight

            color: index % 2 !== 0 ? Constants.tableItemiIntervalBgColor : "transparent"
            border.width: index % 2 !== 0 ? 1 : 0
            border.color: Constants.backBorder

            property int _index: index
            property var _modeldata: modelData

            Row {

                Text {
                    width: 100
                    height: rowsHeight
                    text: index + 1
                    font.bold: false
                    color: textColor
                    verticalAlignment: Text.AlignVCenter
                    horizontalAlignment: Text.AlignHCenter
                    font.pixelSize: textSize
                    elide: Text.ElideRight
                }

                Repeater {
                    id: delegateRepeater
                    model: headerList.length

                    Item {
                        width: (listView.width - 300) / (headerList.length)
                        height: rowsHeight

                        Text {
                            id: _text
                            width: parent.width - 10
                            height: parent.height
                            text: fGetText(index)
                            color: textColor
                            font.bold: false
                            verticalAlignment: Text.AlignVCenter
                            horizontalAlignment: Text.AlignHCenter
                            font.family: textFontFamily
                            font.pointSize: textSize
                            elide: Text.ElideRight
                        }

                        MouseArea {
                            id: labelArea
                            anchors.fill: parent

                            onDoubleClicked: {

                                if (index === 0)
                                    return

                                if (index === 2 || index === 3 || index === 5 || index === 7) {
                                    _text.visible = false
                                    _textfield.visible = true
                                    _textfield.forceActiveFocus()
                                    _textfield.selectAll()
                                }
                            }
                            onClicked: {
                                _text.forceActiveFocus()
                            }
                        }

                        TextField {
                            id: _textfield

                            anchors.fill: parent
                            font.pixelSize: 14

                            property var contentData

                            property bool initialize: false
                            text: index > 0 ? delegateRect._modeldata[contentList[index]].toString(
                                                  ) : delegateRect._modeldata[contentList[index]]

                            selectByMouse: true

                            //文本居中
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            visible: false

                            onActiveFocusChanged: {
                                if (!_textfield.activeFocus) {
                                    parent.modifyEnd()
                                }
                            }

                            RegularExpressionValidator {
                                id: _number
                                regularExpression: /[0-9]{9}+/
                            }

                            onContentDataChanged: {
                                if (initialize)
                                    listView.model.setProperty(delegateRect._index, contentList[index], contentData)
                            }

                            Keys.onReturnPressed: {
                                parent.modifyEnd()
                            }
                            Keys.onEnterPressed: {
                                parent.modifyEnd()
                            }

                            Component.onCompleted: {

                                if (index === 0)
                                    _textfield.readOnly = true

                                if (index > 0) {
                                    _textfield.validator = _number
                                }

                                initialize = true
                            }
                        }

                        ComboBox {
                            id: _combobox
                            visible: false
                            anchors.fill: parent
                            font.pixelSize: 14
                            model: fGetSelectModel(index)

                            textRole: "text"
                            valueRole: "value"
                            selectTextByMouse: true

                            property bool initialize: false

                            popup {
                                x: 0
                                y: _combobox.height
                                width: _combobox.width
                                height: _combobox.model == null ? 0 : _combobox.height * _combobox.count

                                //源码拉过来实现自定义样式
                                contentItem: ListView {
                                    clip: true
                                    implicitHeight: contentHeight
                                    model: _combobox.delegateModel
                                    currentIndex: _combobox.highlightedIndex
                                    highlightMoveDuration: 0

                                    Rectangle {
                                        z: 10
                                        width: parent.width
                                        height: parent.height
                                        color: "transparent"
                                        border.color: _combobox.palette.mid
                                    }

                                    ScrollBar.vertical: ScrollBar {
                                        width: 9
                                        policy: parent.height > 300 ? ScrollBar.AlwaysOn : ScrollBar.AlwaysOff
                                    }
                                }
                            }

                            onCurrentValueChanged: {
                                if (initialize)
                                    listView.model.setProperty(delegateRect._index, contentList[index], currentValue)
                            }

                            Component.onCompleted: {
                                currentIndex = indexOfValue(delegateRect._modeldata[contentList[index]])
                                initialize = true
                            }
                        }

                        Component.onCompleted: {
                            if (index === 1 || index === 4 || index === 6) {
                                _combobox.visible = true
                                _text.visible = false
                            }
                        }

                        //获取对应的下拉model
                        function fGetSelectModel(index) {
                            let arr = []
                            switch (index) {
                            case 1:
                                arr = shakeModes

                                break
                            case 4:
                                arr = shakeIsHeats

                                break
                            case 6:
                                arr = shakePlans
                                break
                            }

                            return arr
                        }

                        //获取对应下拉值
                        function fGetText(index) {
                            let text = ""

                            if (index === 1 || index === 4 || index === 6) {
                                text = _combobox.currentText
                            } else {
                                text = _textfield.text
                            }
                            return text
                        }

                        //赋值
                        function evaluation() {

                            if (_textfield.text === "") {
                                _textfield.text = 0
                            }
                            _textfield.contentData = _textfield.text
                        }

                        function modifyEnd() {
                            _text.visible = true
                            _textfield.visible = false

                            //赋值
                            evaluation()
                        }
                    }
                }

                Item {
                    id: chooseRect
                    width: 200
                    height: rowsHeight
                    Row {
                        anchors.centerIn: parent
                        spacing: 10
                        leftPadding: 5

                        Button {
                            id: deleteBtn
                            width: 90
                            height: 30
                            text: "删除"
                            onClicked: {
                                cusDialog.message = "你是否确认要删除"
                                cusDialog.onlyConfirm = false
                                tempIndex = index
                                cusDialog.open()
                            }
                        }
                    }
                }
            }
        }
    }
}
