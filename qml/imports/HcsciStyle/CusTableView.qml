import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {

    id: root
    signal myCheckStateChanged(int index, var state)

    signal popupWindow(string message, string text, int index)

    //更改所有选中状态
    signal selectAllCheck

    signal cancelAllCheck

    signal buttonClick(int index)

    signal operationClick(int index, int listIndex)

    signal closeAllItemCheck

    property alias searchBtn: searchBtn
    property alias answerRow: answerRow

    //model
    property ListModel model: ListModel {}

    //弹窗
    property CusDialog cusDialog: CusDialog {
        width: 500
        height: 300
        anchors.centerIn: parent
        onlyConfirm: true
        modal: true
    }

    property var tableHeaderData: ["名称", "通量", "说明", "创建时间", "最后修改时间"]

    property var _buttonList: ["新建", "查看"]

    property var _operationList: ["删除", "编辑", "查看"]

    //宽度比值
    property var columnProportion: []

    //list循序表 //model中显示的数据存起来按照list循序显示
    property var tableList

    property int headerHeight: 40

    property int rowsHeight: 40

    property int operationWidth: 300

    property int checkWidth: 100

    property int fontPix: 16

    //临时index
    property int tempIndex: -1

    //删除["delete","deleteSelect",""]
    property string popInfo: ""

    property int _listIndex: 0

    //选项列表
    property var checkList: []

    //顶部菜单栏
    Item {
        id: _item
        width: parent.width
        height: 40
        anchors.top: parent.top

        Row {
            spacing: 10
            anchors.left: _item.left
            Repeater {
                model: _buttonList
                CusButton {
                    text: qsTr(_buttonList[index])
                    width: Constants.buttonWidth
                    height: Constants.buttonHeight
                    onClicked: {
                        buttonClick(index)
                    }
                }
            }
        }

        Row {
            id: row
            spacing: 10
            anchors.right: _item.right

            TextField {
                id: answerRow
                height: _item.height
                selectByMouse: true
                color: Constants.fontLightColor
                focus: true
                placeholderText: "请输入方案名"
            }

            CusButton {
                id: searchBtn
                text: "查找"
                width: Constants.buttonWidth
                height: Constants.buttonHeight
            }
        }
    }

    Rectangle {
        id: _rect
        width: parent.width
        height: parent.height - _item.height
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: _item.bottom
        anchors.topMargin: 10

        color: Constants.bodyDeepBackground
        border.width: 1
        border.color: Constants.backBorder
        radius: 5

        ListView {
            id: listView

            width: parent.width - 30
            height: parent.height - 30
            anchors.centerIn: parent

            header: headerView

            //流程中需要显示数据的顺序
            boundsBehavior: Flickable.StopAtBounds

            model: root.model.count

            delegate: Rectangle {
                id: delegateRect
                property var _data: root.model.get(index)   //取出一条记录
                property int _index: index
                property bool checked: false

                width: listView.width
                height: rowsHeight
                color: checked ? Constants.tableItemCheckedBgColor : (index % 2 !== 0 ? Constants.tableItemiIntervalBgColor : "transparent")
                border.width: index % 2 !== 0 ? 1 : 0
                border.color: Constants.backBorder

                Connections {
                    target: root
                    function onCloseAllItemCheck() {
                        delegateRect.checked = false
                    }
                }

                MouseArea {
                    id: area
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        mockClick()
                    }

                    //实现每行互斥
                    function mockClick() {
                        closeAllItemCheck()
                        delegateRect.checked = true
                    }
                }

                Row {
                    Item {
                        id: checkItem
                        width: checkWidth
                        height: rowsHeight

                        CheckBox {
                            id: checkbox
                            anchors.centerIn: parent
                            onCheckStateChanged: {
                                root.myCheckStateChanged(index, checkState)
                            }

                            onClicked: area.mockClick()

                            Connections {
                                target: root

                                function onSelectAllCheck() {
                                    checkbox.checkState = Qt.Checked
                                }

                                function onCancelAllCheck() {
                                    checkbox.checkState = Qt.Unchecked
                                }
                            }
                        }
                    }

                    //一条记录中的关键信息
                    Repeater {
                        id: repeater
                        model: tableHeaderData.length

                        delegate: Item {
                            width: (delegateRect.width - checkWidth - operationWidth) * getColumnProportion(index)
                            height: rowsHeight

                            Text {
                                text: delegateRect._data[root.tableList[index]]     //一条记录中的每个部分
                                font.pixelSize: 12
                                elide: Text.ElideRight
                                leftPadding: 3
                                rightPadding: 3
                                color: Constants.fontLightColor
                                anchors.fill: parent
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                        }
                    }

                    //一行中右侧的操作按钮
                    Item {
                        id: operationItem
                        width: operationWidth
                        height: rowsHeight

                        RowLayout {
                            width: parent.width * 4 / 5
                            height: parent.height * 3 / 5
                            anchors.centerIn: parent

                            Repeater {
                                model: _operationList

                                CusButton {
                                    text: qsTr(_operationList[index])
                                    Layout.fillHeight: true
                                    Layout.fillWidth: true
                                    onClicked: {
                                        area.mockClick()
                                        operationClick(index, delegateRect._index)
                                    }
                                }
                            }
                        }
                    }
                }
            }

            onCountChanged: {
                checkList = []
            }
        }

        //表格的header
        Component {
            id: headerView

            Rectangle {
                width: listView.width
                height: headerHeight
                border.width: 1
                border.color: Constants.tableHeadBorderColor
                color: Constants.tableHeadbgColor
                z: 10

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        parent.forceActiveFocus()
                    }
                }

                Row {

                    Item {
                        width: checkWidth
                        height: headerHeight

                        CheckBox {
                            anchors.centerIn: parent

                            onCheckStateChanged: {
                                if (checkState == Qt.Unchecked) {
                                    root.cancelAllCheck()
                                } else {
                                    root.selectAllCheck()
                                }
                            }
                        }
                    }

                    Repeater {
                        id: headerRepeater
                        model: tableHeaderData.length

                        Item {
                            width: (listView.width - checkWidth - operationWidth) * getColumnProportion(index)
                            height: headerHeight

                            Text {
                                width: parent.width - 6
                                height: parent.height
                                font.pixelSize: fontPix
                                text: qsTr(tableHeaderData[index])
                                font.weight: Font.Normal
                                elide: Text.ElideRight
                                color: Constants.fontLightColor
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                        }
                    }

                    Item {
                        width: operationWidth
                        height: headerHeight

                        Text {
                            width: parent.width - 6
                            height: parent.height
                            text: qsTr("操作")
                            font.pixelSize: fontPix
                            font.weight: Font.Normal
                            color: Constants.fontLightColor
                            font.bold: true
                            elide: Text.ElideRight
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }
            }
        }
    }

    //处理弹窗样式
    Connections {
        target: root
        function onPopupWindow(messages, text, listIndex) {
            popInfo = text
            _listIndex = listIndex
            switch (text) {
            case "deleteSelect":
                cusDialog.onlyConfirm = false
                break
            case "delete":
                cusDialog.onlyConfirm = false
                break
            default:
                cusDialog.onlyConfirm = true
            }
            cusDialog.message = messages
            cusDialog.open()
        }

        //接受选项变化
        function onMyCheckStateChanged(index, state) {

            if (state === Qt.Checked) {
                checkList.push(index)
            } else {
                let i = checkList.indexOf(index)
                checkList.splice(i, 1)
            }
        }
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-02-01
     * @Creator          Nueck
     * @FuncPurpose      比例判断
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function isValid() {
        if (model.count + 2 === columnProportion.length) {
            return columnProportion
        } else {
            return []
        }
    }

    //获取想对应的比值大小
    function getColumnProportion(index) {
        let data = isValid()

        if (data.length !== 0) {
            let sum = 0
            for (var i in data) {
                sum += i
            }

            if (sum == 0) {
                return 1 / tableHeaderData.length
            }
            return data[index] / sum
        } else {
            return 1 / tableHeaderData.length
        }
    }
}
