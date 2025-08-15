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
    property int textSize: 14

    property StrategyModel strategyModel
    property int tempIndex: -1

    //外部弹窗
    property CusDialog cusDialog

    Column {

        anchors.fill: parent

        Item {
            width: parent.width
            height: parent.height - btnMenu.height

            ListView {
                id: listView
                clip: true
                anchors.fill: parent
                anchors.horizontalCenter: parent.horizontalCenter

                cacheBuffer: 40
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
                        data[contentList[0]] = "新增策略"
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
                        id: headerItem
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
                            id: headerItemArea
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: {
                                parent.forceActiveFocus()
                            }
                            onEntered: pop.open()

                            onExited: pop.close()
                        }

                        Popup {
                            id: pop
                            x: headerItem.width
                            y: -headerItem.height

                            background: Rectangle {
                                radius: 8
                                color: "#757575"
                                opacity: 0.9
                            }
                            contentItem: Text {
                                text: qsTr(headerList[index])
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
                    color: Constants.fontLightColor
                    font.bold: false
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
                            text: qsTr(_textfield.text)
                            color: Constants.fontLightColor
                            font.bold: false
                            verticalAlignment: Text.AlignVCenter
                            horizontalAlignment: Text.AlignHCenter
                            font.pixelSize: textSize
                            elide: Text.ElideRight
                        }

                        MouseArea {
                            id: labelArea
                            anchors.fill: parent

                            onDoubleClicked: {
                                _text.visible = false
                                _textfield.visible = true
                                _textfield.forceActiveFocus()
                                _textfield.selectAll()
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
                                if (initialize) {
                                    listView.model.setProperty(delegateRect._index, contentList[index], contentData)
                                }
                            }

                            Keys.onReturnPressed: {
                                parent.modifyEnd()
                            }
                            Keys.onEnterPressed: {
                                parent.modifyEnd()
                            }

                            Component.onCompleted: {

                                if (index > 0) {
                                    _textfield.validator = _number
                                }
                                initialize = true
                            }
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
