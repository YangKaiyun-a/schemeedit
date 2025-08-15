import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Controls.Universal
import View.PCR

Flickable {

    id: root

    property alias _listView: listView

    clip: true

    contentWidth: Math.max(listView.width, width)
    contentHeight: height

    boundsMovement: Flickable.StopAtBounds
    boundsBehavior: Flickable.DragAndOvershootBounds

    ListView {
        id: listView
        width: _width
        height: parent.height - horizontalScrollBar.height
        clip: true
        interactive: false
        //布局改成水平
        orientation: ListView.Horizontal

        model: pcrLogic.pcrListModel
        delegate: pcrEdit
    }

    ScrollBar.horizontal: ScrollBar {
        id: horizontalScrollBar
        height: 12
        policy: ScrollBar.AlwaysOn
    }

    Component {
        id: pcrEdit

        Rectangle {
            id: pcrRect
            width: pcrListView._width + border.width * 2
            height: listView.height
            border.width: 1
            border.color: "#818996"

            //设置内部的model
            property ListModel _innerModel: innerModel

            //默认第一次加载不去触发文本改动信号函数
            property bool initialize: false

            Connections {
                target: pcrView
                function onCloseClicked() {
                    pcrRect.border.width = 1
                    pcrRect.border.color = "#818996"
                }
                function onOpenClicked() {
                    pcrRect.border.width = 4
                    pcrRect.border.color = "#bac6d9"
                }
            }

            ColumnLayout {
                width: parent.width - border.width * 2
                height: parent.height - border.width * 2
                anchors.centerIn: parent

                spacing: 0

                Rectangle {
                    Layout.fillWidth: true
                    Layout.minimumHeight: 50
                    color: "#bababa"
                    border.width: 1
                    border.color: "#818996"
                    Text {
                        text: qsTr("阶段" + (index + 1))
                        anchors.fill: parent
                        font.weight: Font.Normal
                        font.pixelSize: fontPix
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }

                PCRListView {
                    id: pcrListView
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    _index: index
                    _model: pcrRect._innerModel
                    lastViewLineYRatio: index > 0 ? listView.model.get(index - 1).ratio : 1
                    mainlistView: listView
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.minimumHeight: 100
                    color: "#bababa"
                    border.width: 1
                    border.color: "#818996"

                    Row {
                        anchors.centerIn: parent
                        spacing: 10
                        Text {
                            width: 80
                            height: 40
                            text: qsTr("循环次数")
                            font.weight: Font.Normal
                            font.pixelSize: fontPix
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }

                        TextField {
                            width: 50
                            height: 30
                            text: times
                            anchors.verticalCenter: parent.verticalCenter
                            validator: RegularExpressionValidator {
                                regularExpression: /^([0-9]{2})/g
                            }
                            onTextChanged: {
                                if (pcrRect.initialize) {
                                    var num = Number(text)
                                    pcrLogic.pcrListModel.setProperty(index, "times", num)
                                }
                            }
                        }
                    }
                }
            }

            Component.onCompleted: {

                //避免边缘丢失
                pcrView._width = pcrView._width + border.width * 2
                initialize = true
            }
        }
    }
}
