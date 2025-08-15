import QtQuick
import QtQuick.Controls
import HcsciStyle
import Backend

Item {
    id: _processViewComponent

    property alias nodeCompoent: nodeCompoent

    Component {
        id: nodeCompoent
        NodeButtonComponent {
            id: mybutton

            width: bgRect.buttonWidth
            height: bgRect.buttonHeight
            text: name
            _type: type

            property int pastIndex: -1
            property int currentIndex: index
            property bool initialized: false
            property bool displaying: false

            Loader {

                id: viewLoader
                width: 80
                parent: branchBtn
                x: branchBtn.width + 10
                y: 0
                visible: branchBtn.checked ? true : false
            }

            //节点图
            Component {
                id: innerComponent

                ListView {
                    id: innerListView

                    //限制分支
                    property int currentDeep: deep + 1

                    //传给下层上一节点的位置
                    property int lastIndex: index

                    cacheBuffer: 10

                    height: count * bgRect.buttonHeight + spacing * count
                    model: branch_data
                    anchors.horizontalCenter: parent.horizontalCenter
                    boundsBehavior: Flickable.StopAtBounds

                    snapMode: ListView.SnapToItem

                    delegate: nodeCompoent

                    spacing: bgRect.topM

                    displaced: Transition {
                        NumberAnimation {
                            properties: "x,y"
                            easing.type: Easing.OutQuad
                        }
                    }
                    add: Transition {
                        PropertyAnimation {
                            property: "opacity"
                            from: 0
                            to: 1
                            duration: 200
                        }
                    }
                    remove: Transition {
                        PropertyAnimation {
                            property: "opacity"
                            from: 1
                            to: 0
                            duration: 200
                        }
                    }

                    onCountChanged: {
                        if (processLogic.isFocusEnd && processLogic.selectedNodeList.length === 0
                                && !processLogic.addNodeToMain) {
                            innerListView.itemAtIndex(count - 1).mockClicked()
                        }
                    }
                }
            }

            //插入删除界面
            Popup {
                id: buttonPop
                x: buttonArea.mouseX
                y: buttonArea.mouseY

                margins: 0
                padding: 0

                background: Rectangle {
                    opacity: 0
                }

                Column {
                    anchors.fill: parent

                    Button {
                        width: 100
                        height: 35
                        text: "删除"
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                mybutton.deleteButton()
                                buttonPop.close()
                            }
                        }
                    }
                }
            }

            //标签弹窗
            Popup {
                id: pop
                x: mybutton.width + 5
                y: mybutton.height / 4

                visible: mybutton.hovered ? true : false
                opacity: 0

                background: Rectangle {
                    anchors.fill: parent
                    radius: 8
                    color: "#757575"
                    opacity: 0.9
                }

                contentItem: Text {
                    text: name
                }
            }

            //小按钮的样式
            //分支查看按钮
            NodeButtonComponent {
                id: branchBtn
                width: bgRect.buttonWidth * 4 / 5
                height: bgRect.buttonHeight * 4 / 5
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.right
                anchors.leftMargin: 10
                _type: ProcessLogicObject.FlowNode

                visible: false
                checkable: true
                hoverEnabled: true

                //弹窗
                Popup {
                    id: branchPop
                    x: parent.width + 5
                    y: parent.height / 4
                    focus: false
                    visible: branchBtn.hovered ? true : false
                    opacity: 0

                    background: Rectangle {
                        anchors.fill: parent
                        radius: 8
                        color: "#757575"
                        opacity: 0.9
                    }

                    contentItem: Text {
                        text: qsTr(textEdit.text)
                    }
                }

                //分支删除删除界面
                Popup {
                    id: branchPop1
                    x: branchArea.mouseX
                    y: branchArea.mouseY

                    background: Rectangle {
                        opacity: 0
                    }

                    Column {
                        anchors.fill: parent

                        Button {
                            width: 80
                            height: 35
                            text: "删除分支"
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {

                                    //如果满足禁止条件
                                    if (processLogic.prohibitionCondition())
                                        return

                                    //清除右侧数据
                                    viewLoader.item.model.clear()
                                    branchPop1.close()
                                    branchBtn.checked = false
                                    branchBtn.visible = false
                                    addRBtn.visible = true
                                }
                            }
                        }
                    }
                }

                //文本内容
                Text {
                    id: contentText
                    anchors.fill: parent

                    text: qsTr(textEdit.text)
                    //文本居中
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }

                MouseArea {
                    id: branchArea
                    anchors.fill: branchBtn
                    acceptedButtons: Qt.AllButtons

                    //设置双击间隔
                    pressAndHoldInterval: 200

                    onClicked: function (mouse) {

                        //更改节点的索引
                        if (!branchBtn.checked) {
                            branchBtn.checked = true
                        } else {
                            branchBtn.checked = false
                        }

                        //运行时候禁止删除
                        if (processLogic.prohibitionCondition()) {
                            return
                        }

                        //判断右键
                        if (mouse.button === Qt.RightButton) {
                            branchPop1.open()
                        } else {
                            branchPop1.close()
                        }
                    }

                    onDoubleClicked: {

                        //如果满足禁止条件
                        if (processLogic.prohibitionCondition())
                            return

                        textEdit.visible = true
                        contentText.visible = false
                        textEdit.forceActiveFocus()
                        textEdit.selectAll()
                    }
                }

                //输入框
                TextField {
                    id: textEdit

                    width: parent.width * 3 / 4
                    height: parent.height
                    anchors.centerIn: parent
                    font.pixelSize: contentText.font.pixelSize
                    text: branch_name

                    autoScroll: true
                    selectByMouse: true

                    //文本居中
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    visible: false

                    onTextChanged: {
                        branch_name = text
                    }

                    onActiveFocusChanged: {
                        if (!textEdit.activeFocus) {
                            branchBtn.modifyEnd()
                        }
                    }
                }

                //中间的大回车
                Keys.onReturnPressed: {
                    branchBtn.modifyEnd()
                }

                //小键盘回车
                Keys.onEnterPressed: {
                    branchBtn.modifyEnd()
                }

                //按钮的状态变化
                onCheckedChanged: changeBranchIndex()

                //修改结束
                function modifyEnd() {
                    textEdit.visible = false
                    contentText.visible = true
                }

                function changeBranchIndex() {

                    //根据点击状态
                    if (branchBtn.checked) {

                        processLogic.addNodeToMain = false

                        //储存当前节点
                        processLogic.lastNodeIndex = processLogic.currentNodeIndex

                        //更改索引
                        processLogic.currentNodeIndex["deep"] = deep

                        processLogic.currentNodeIndex["currentIndex"] = -1

                        processLogic.currentNodeIndex["prevIndex"] = index
                    } else {

                        processLogic.addNodeToMain = true
                        //重置索引
                        processLogic.currentNodeIndex = processLogic.lastNodeIndex
                    }
                }
            }

            //输入框和主要点击
            MouseArea {
                id: buttonArea
                anchors.fill: parent
                acceptedButtons: Qt.AllButtons

                onClicked: function (mouse) {

                    //判断右键
                    if (mouse.button === Qt.RightButton) {

                        //如果满足禁止条件
                        if (processLogic.prohibitionCondition()) {
                            return
                        }

                        buttonPop.open()
                    } else {
                        buttonPop.close()
                        mybutton.mockClicked()
                    }
                }

                onDoubleClicked: {
                    if (mybutton._type === ProcessLogicObject.MarkNode) {
                        mybutton._text.visible = false
                        mybuttonEdit.visible = true
                        //焦点在mybutton
                        mybuttonEdit.forceActiveFocus()
                    }
                }
            }

            //添加标志节点的可编辑功能
            TextField {
                id: mybuttonEdit

                width: mybutton.width / 2
                height: mybutton.height
                anchors.centerIn: mybutton
                font.pixelSize: mybutton.font.pixelSize
                text: name

                autoScroll: true
                selectByMouse: true

                //文本居中
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                visible: false

                onTextChanged: {
                    if (mybutton._type === ProcessLogicObject.MarkNode) {
                        //显示的数据
                        mybutton._text.text = text
                        //model中数据
                        mybutton.updateMarkData(text)
                    }
                }

                onActiveFocusChanged: {
                    if (!mybuttonEdit.activeFocus) {
                        mybutton.modifyEnd()
                    }
                }
            }

            //中间的大回车
            Keys.onReturnPressed: {
                mybutton.modifyEnd()
            }

            //小键盘回车
            Keys.onEnterPressed: {
                mybutton.modifyEnd()
            }

            //添加分支按钮
            RoundButton {
                id: addRBtn
                width: 25
                height: 25
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.right
                anchors.leftMargin: -10
                enabled: !processLogic.prohibitionCondition()

                visible: !processLogic.prohibitionCondition()
                hoverEnabled: true
                onClicked: {

                    //满足禁用条件则无法添加分支
                    if (processLogic.prohibitionCondition())
                        return

                    //添加分支默认为空的
                    viewLoader.sourceComponent = innerComponent
                    branchBtn.visible = true
                    addRBtn.visible = false

                    bgRect.closeBranchChecked()
                    branchBtn.checked = true
                }

                Popup {
                    id: rbtnPop
                    x: parent.width + 5
                    y: parent.height / 4
                    focus: false
                    visible: addRBtn.hovered ? true : false
                    opacity: 0

                    background: Rectangle {
                        anchors.fill: parent
                        radius: 8
                        color: "#757575"
                        opacity: 0.9
                    }

                    contentItem: Text {
                        text: qsTr("添加分支")
                    }
                }
            }

            Connections {
                target: bgRect
                function onCloseChecked() {
                    mybutton.checked = false
                }

                function onCloseBranchChecked() {
                    branchBtn.checked = false
                }
            }

            //添加信号处理
            Connections {
                target: processLogic
                function onAddNode(e_name, type) {

                    //如果分支打开//添加分支第一节点
                    if (branchBtn.visible) {
                        if (processLogic.currentNodeIndex["currentIndex"] === -1
                                && deep === processLogic.currentNodeIndex["deep"]
                                && index === processLogic.currentNodeIndex["prevIndex"]) {
                            mybutton.insertBranchButton()
                            return
                        }
                    }

                    if (index === processLogic.currentNodeIndex["currentIndex"]
                            && deep === processLogic.currentNodeIndex["deep"]
                            && prevIndex === processLogic.currentNodeIndex["prevIndex"]) {

                        mybutton.insertButton(e_name, type)
                    }
                }

                function onNodeDataChanged() {
                    if (mybutton._type === ProcessLogicObject.ConfigNode) {

                        //                        if (index === processLogic.currentNodeIndex["currentIndex"]
                        //                                && deep === processLogic.currentNodeIndex["deep"]) {
                        //                            mybutton.updateConfigNodeName()
                        //                        }
                    }
                }

                //停止闪烁
                function onStopFlashing() {

                    mybutton.flicker = false
                }

                function onFlashing(flashName) {

                    if (flashName === name && deep === processLogic.flashingNodeIndex["deep"]) {

                        mybutton.flicker = true
                    }
                }
            }

            //回车删除节点
            Keys.onDeletePressed: {
                if (mybutton.displaying) {
                    mybutton.deleteButton()
                }
            }

            onActiveFocusChanged: {
                if (!mybutton.activeFocus) {
                    mybutton.displaying = false
                }
            }

            //index变化时候
            onCurrentIndexChanged: {

                //移动节点位置重置手动输入参数位置
                var _index = processLogic.manualParameterList.findIndex(function (element) {
                    return element.index === pastIndex && element.deep === deep
                })

                if (_index > -1)
                    processLogic.manualParameterList[_index].index = currentIndex

                //将节点删除
                pastIndex = currentIndex
            }

            //组件初始化的时候
            Component.onCompleted: {

                //按钮组件初始化的时候确定上一个节点和这个层的深度
                deep = parent.parent.currentDeep

                prevIndex = deep !== 0 ? parent.parent.lastIndex : -1

                //判断branch有值吗
                switch (true) {
                case branch_data.count !== 0:
                    viewLoader.sourceComponent = innerComponent
                    branchBtn.visible = true
                    addRBtn.visible = false
                    break
                case deep > 0:
                    //当分支超过两个的时候无法添加分支(其他组件走默认)
                    addRBtn.visible = false
                    return
                }

                switch (mybutton._type) {
                case ProcessLogicObject.GroupNode:
                    addRBtn.visible = false
                    mybutton.subText = ["组合"]
                    break
                case ProcessLogicObject.ConfigNode:
                    addRBtn.visible = false
                    initConfigNodeName()
                    break
                case ProcessLogicObject.MarkNode:
                    addRBtn.visible = false
                    break
                }

                initialized = true
            }

            //点击事件后的函数
            function mockClicked() {
                mybutton.changeIndex()
                //聚焦
                mybutton.forceActiveFocus()

                bgRect.closeChecked()
                mybutton.checked = true

                mybutton.updataDataView()
            }

            //修改结束
            function modifyEnd() {
                mybuttonEdit.visible = false
                mybutton._text.visible = true
            }

            //改变按钮的临时的索引
            function changeIndex() {

                processLogic.currentNodeIndex["deep"] = deep

                processLogic.currentNodeIndex["currentIndex"] = index

                //更改的上一个节点的位置
                prevIndex = deep !== 0 ? parent.parent.lastIndex : -1

                processLogic.currentNodeIndex["prevIndex"] = prevIndex

                mybutton.parent.parent.currentIndex = index

                //先清空
                processLogic.selectedNodeList = []
                processLogic.selectedNodeList.push(processLogic.currentNodeIndex)
            }

            //将分支的索引

            //删除键删除
            function deleteButton() {

                if (processLogic.prohibitionCondition())
                    return

                //用于删除手动输入的参数
                var _index = processLogic.manualParameterList.findIndex(function (element) {
                    return element.index === index && element.deep === deep
                })

                if (_index > -1)
                    processLogic.manualParameterList.splice(_index, 1)

                //不聚焦最后
                processLogic.isFocusEnd = false

                //如果删除是当前显示的页面清除右侧显示
                if (index === processLogic.currentNodeIndex["currentIndex"]) {
                    processLogic.nodeDataModel.clear()
                    processLogic.resetCurrentNodeIndex()
                }
                //删除数组中这个元素
                parent.parent.model.remove(index)
            }

            //插入
            function insertButton(name, type) {
                //插入到这个元素的后面
                parent.parent.model.insert(index + 1, processLogic.getProcessJson(name, type))
            }

            //插入分支节点给末尾
            function insertBranchButton(name, type) {

                processLogic.isFocusEnd = true
                //获取数据
                var m_name = processLogic.temporarynNode.e_name
                var m_type = processLogic.temporarynNode.type
                var json = processLogic.getProcessJson(m_name, m_type)
                //添加节点数据
                viewLoader.item.model.append(json)
            }

            //更新DataView数据
            function updataDataView() {

                //更新数据(如果现在不处于显示状况，避免每次点击都重新加载数据)
                if (!mybutton.displaying) {
                    processLogic.displayData(parent.parent.model.get(index).data, e_name, mybutton._type)
                    displaying = true
                }
            }

            //更新标志节点中的数据
            function updateMarkData(text) {

                if (!initialized)
                    return

                parent.parent.model.get(index).name = text
                parent.parent.model.get(index).e_name = text

                //将data数据替换成名称
                let json = parent.parent.model.get(index).data
                json["stage_message"] = text
                parent.parent.model.get(index).data = json
            }

            //初始化配置节点的数据
            function initConfigNodeName() {

                if (e_name === "select_table") {
                    initSelectTable()
                }
            }

            //更新配置节点的显示内容
            function updateConfigNodeName() {}

            //如果是选择台面的节点更新数据和表一致
            function initSelectTable() {

                var m_json = parent.parent.model.get(index).data

                let data = processLogic.judgmentType(processTableLogic.nowRowData["flux"], -1)

                m_json["flux"] = data

                parent.parent.model.get(index).data = m_json
            }

            //更新选择台面的数据给表
            function updateSelectTable() {
                processTableLogic.nowRowData["flux"] = parent.parent.model.get(index).data["flux"]
            }
        }
    }
}
