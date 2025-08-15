import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {

    id: root

    implicitWidth: 200
    implicitHeight: 40

    //输入名称
    property string inputName

    //输入的文本内容
    property string textContent: ""

    //下拉菜单的model值
    property var comBoxModel

    property string contentData: ""

    //元素间距
    property int elementSpacing: 10

    //字体大小
    property int fontPix: 14

    property var _validator: null

    state: "TextField"

    RowLayout {

        anchors.fill: parent

        Text {
            id: containertText
            Layout.fillHeight: true
            Layout.leftMargin: elementSpacing * 2
            Layout.rightMargin: elementSpacing
            Layout.minimumWidth: 50
            Layout.maximumWidth: 150
            Layout.alignment: Qt.AlignLeft
            font.weight: Font.Normal
            elide: Text.ElideRight
            horizontalAlignment: Text.AlignLeft
            verticalAlignment: Text.AlignVCenter
            font.pixelSize: fontPix
            text: qsTr(inputName)
        }

        Loader {
            id: afterLoader
            active: false
            visible: false
            Layout.preferredWidth: 150
            Layout.rightMargin: elementSpacing
            Layout.minimumHeight: parent.height * 3 / 5
            asynchronous: true
        }
    }

    Component {
        id: unit
        Text {
            elide: Text.ElideRight
            font.pixelSize: fontPix
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            text: qsTr(unitText)
        }
    }

    //TODO:
    //文字输入框（多行）
    Component {
        id: textArea
        TextArea {}
    }
    //文字输入框(一行)
    Component {
        id: textField
        TextField {
            autoScroll: true
            text: textContent
            selectByMouse: true
            font.pixelSize: fontPix
            mouseSelectionMode: TextInput.SelectCharacters
            validator: _validator
            onTextChanged: {
                contentData = text
            }
        }
    }
    //下拉菜单
    Component {
        id: comboBox
        ComboBox {
            id: box
            model: comBoxModel
            font.pixelSize: fontPix
            selectTextByMouse: true

            property string content: textContent

            popup {
                x: 0
                y: box.height
                width: box.width
                height: box.model == null ? 0 : box.height * box.count

                //源码拉过来实现自定义样式
                contentItem: ListView {
                    clip: true
                    implicitHeight: contentHeight
                    model: box.delegateModel
                    currentIndex: box.highlightedIndex
                    highlightMoveDuration: 0

                    Rectangle {
                        z: 10
                        width: parent.width
                        height: parent.height
                        color: "transparent"
                        border.color: box.palette.mid
                    }

                    ScrollBar.vertical: ScrollBar {
                        width: 9
                        policy: parent.height > 300 ? ScrollBar.AlwaysOn : ScrollBar.AlwaysOff
                    }
                }
            }
            onCurrentValueChanged: {
                contentData = currentValue
            }

            Component.onCompleted: {
                currentIndex = 0
            }
            onContentChanged: {

                if (content === "") {
                    currentIndex = 0
                } else {
                    currentIndex = indexOfValue(content)
                }
            }
        }
    }
    states: [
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
        }
    ]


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
        textContent = ""
        switch (state) {
        case "TextField":
            afterLoader.item.clear()
            break
        case "ComboBox":
            afterLoader.item.currentIndex = 0
            break
        }
    }
}
