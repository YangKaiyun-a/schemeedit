import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import HcsciStyle

Item {

    id: paramBox

    //json 结构 "index": 1,（（必要）当前节点的位置）
    //    "name": "select_table", （（必要）节点参数名称）
    //    "cName": "选择台面",（（必要）节点参数页面显示数据）
    //    "paramType": "ComboBox",（（必要）使用什么组件（））
    //    "displayText": true,(（必要）当前节点是否显示)
    //    "value": "",（（必要）节点默认值）
    //    "ratio": 0,（（可选）默认0，（只在TextField下生效）节点参数转换比值，如2，在界面写1，实际解析为100）
    //    "unit": "个",（可选）（单位显示，""则不显示（限制于输入框））
    //    "modelType": 8,（（firstInitData为true的时候必要）需要加载的数据类型）
    //    "materialArg": "0",（（firstInitData为true的时候必要）如果是材料，材料的限制）
    //    "extraModel": [],（（可选）（只在下拉菜单生效）下拉菜单中其他特殊参数结构{"name":"","value":""}）
    //    "OpenManualBtn": false,(（可选）是否打开手动按钮 （ComboBox下生效）)
    //    "OpenAutoBtn": false,（（可选）是否打开自动，上面两个如果写true则只打开手动输入方式）
    //    "autoText": "",（自动打开的时候，按钮点下 显示文本（OpenAutoBtn为true时候必须添加））
    //    "autoName": "",（自动打开的时候，按钮的显示文本（OpenAutoBtn为true时候必须添加））
    //    "autoValue": "",（自动打开的时候，按钮点下，需要解析的参数（OpenAutoBtn为true时候必须添加））
    //    "target": -1,((可选)-1没有参数关联，>0 需要关联参数的index（同组））
    //    "syncDataTarget": -1,(（可选）,-1,不启用，需要把当前数据和其他参数同步的index（目前只支持节点内参数同步）（同组）)
    //    "firstInitData": true（（可选）是否加载类型数据）
    //    "isStorageManualParam":false (（可选）是否需要存储手动参数 ,（全局生效）)
    //    "isReadManualParam":false (（可选）是否需要读取手动参数（限制于下拉菜单）（全局生效）)
    //    "changeEditIndex":1(（可选）是否更改某个index为手动输入手动（限制于下拉菜单）（同组）)
    //    "changeEditValue":""(（可选）当下拉菜单的值为这个时候触发changeEditIndex目标（限制于下拉菜单）（同组）)
    //    注意需要用的上面的功能需要在同组中使用，不同组不生效
    //

    //输入的文本内容
    property string textContent: value

    property string contentData

    //元素水平间距
    property int elementSpacing: 10

    //字体大小
    property int fontPix: 14

    //单位
    property string unitText: ""

    //是否初始化完成
    property bool initialize: false

    //不可使用
    property bool _enable: !processLogic.prohibitionCondition()

    //索引
    property int boxIndex: index

    //数据中的节点中的index
    property int nodeIndex: paramBg.nodeDataIndex

    //打开设置
    property bool openSetting: false

    //预加载数据
    property ListModel preloadData: ListModel {}

    state: paramType

    //CheckBox选择状态
    property int _checked: 0

    RowLayout {

        id: innerRowLayout

        anchors.fill: parent
        spacing: 0

        Text {
            id: _text
            text: qsTr(cName)
            Layout.fillHeight: true
            Layout.maximumWidth: textWidth
            Layout.minimumWidth: textWidth
            Layout.alignment: Qt.AlignLeft
            elide: Text.ElideRight
            visible: displayText
            color: Constants.fontLightColor
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            topPadding: 10
            font.pixelSize: 12
        }

        Loader {
            id: afterLoader
            visible: false
            active: false
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.leftMargin: elementSpacing
        }

        //单位
        Loader {
            id: unitLoader
            visible: typeof unit !== "undefined" && unit !== ""
            active: visible
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.minimumHeight: 20
            Layout.maximumWidth: 40
            sourceComponent: Text {
                elide: Text.ElideRight
                font.pixelSize: fontPix
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: qsTr(unit)
                color: Constants.fontLightColor
            }
        }
    }

    //文字输入框(一行)
    Component {
        id: textField
        TextFieldComponent {}
    }
    //下拉菜单
    Component {
        id: comboBox
        ComboBoxComponent {}
    }

    //单选框
    Component {
        id: checkBox

        Item {

            CheckBox {
                id: _checkbox
                enabled: _enable
                width: 20
                height: parent.height

                onCheckStateChanged: {

                    if (initialize) {
                        if (checkState === Qt.Checked)
                            contentData = 1
                        else
                            contentData = 0
                    }
                }

                Component.onCompleted: {

                    if (Number.isNaN(Number(textContent))) {
                        _checked = 0
                    } else if (Number(textContent) > 1) {
                        _checked = 0
                    } else {
                        _checked = Number(textContent)
                    }

                    if (paramBox._checked === 1)
                        checkState = Qt.Checked
                    else
                        checkState = Qt.Unchecked

                    initialize = true
                }
            }

            Text {
                id: _checkboxText
                width: parent.width - _checkbox.width
                height: parent.height
                anchors.left: _checkbox.right
                anchors.leftMargin: elementSpacing
                text: qsTr(cName)
                color: Constants.fontLightColor
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
            }
        }
    }

    //文字输入框（多行）
    Component {
        id: textArea
        TextArea {}
    }

    states: [
        State {
            name: "CheckBox"
            PropertyChanges {
                target: afterLoader
                visible: true
                active: true
                sourceComponent: checkBox
            }
            PropertyChanges {
                target: _text
                visible: true
                text: ""
            }
        },
        State {
            name: "TextField"
            PropertyChanges {
                target: afterLoader
                active: true
                visible: true
                sourceComponent: textField
            }
        },
        State {
            name: "ComboBox"
            PropertyChanges {
                target: afterLoader
                active: true
                visible: true
                sourceComponent: comboBox
            }
        },

        State {
            name: "TextArea"
            PropertyChanges {
                target: afterLoader
                active: true
                visible: true
                sourceComponent: textArea
            }
        },

        State {
            name: "Empty"
            PropertyChanges {
                target: paramBox
                visible: false
                initialize: true
                height: 0
                //用于默认值设置
                contentData: value
            }

            PropertyChanges {
                target: innerRowLayout
                visible: false
                height: 0
            }
        }
    ]
    //数据更改的时候更改节点中的数据
    onContentDataChanged: {
        //默认值不使用数据变化
        if (nodeIndex === -1)
            return

        if (typeof ratio === "undefined") {
            //更新数据
            processLogic.updateViewModifyData(name, contentData, 0)
        } else {
            processLogic.updateViewModifyData(name, contentData, ratio)
        }

        paramBox.swicthSyncData()
    }

    Connections {
        target: paramComponent
        function onSwitchOtherData(m_index, m_model) {

            //判断当前的节点
            if (m_index !== index)
                return

            switch (paramType) {
            case "Empty":
                contentData = m_model
                break
            }
        }
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-25
     * @Creator          Nueck
     * @FuncPurpose      清空
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function clear() {
        if (state === "TextField") {
            afterLoader.item.clear()
        }
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-19
     * @Creator          Nueck
     * @FuncPurpose      将同步数据发送给目标组件
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function swicthSyncData() {

        //使得同步数据可选(参数未定义不执行)
        if (typeof syncDataTarget === "undefined")
            return

        //同步其他参数数据
        if (syncDataTarget > -1) {
            switchOtherData(syncDataTarget, contentData)
        }
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-17
     * @Creator          Nueck
     * @FuncPurpose      重置ComboBox索引的
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function resetComboBoxIndex() {
        if (state === "ComboBox") {
            afterLoader.item.changeIndexToFirst()
        }
    }
}

/*##^##
Designer {
    D{i:0;autoSize:true;formeditorZoom:1.25}
}
##^##*/

