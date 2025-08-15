import QtQuick
import QtQuick.Controls
import HcsciStyle
import Backend

//视图中单个参数代理
Item {

    id: paramComponent

    //单个元素的大小
    readonly property int elementHeight: 40
    //画线间距
    readonly property int lineBorder: 10
    //文字宽度
    readonly property int textWidth: 90

    //切换数据
    signal switchOtherData(int index, var model)

    //更新所有关联数据
    signal switchAllData

    //更新index为手动输入
    signal changeToEditIndex(int index)

    //重置index为输入方式
    signal reChangeEditIndex(int index)

    width: paramListView.width
    height: elementHeight * paramRepeater.model.count + paramRepeater.model.count * paramColum.spacing

    Item {
        id: paramBg
        width: parent.width
        height: parent.height
        anchors.centerIn: parent

        property int nodeDataIndex: index

        //布局为单行的时候
        Item {

            id: singleRow
            anchors.fill: parent

            //如果是单行则显示
            visible: layout === ParamDataLogicObject.Single

            Text {
                id: _text
                text: qsTr(name)
                width: displayText ? textWidth : 0
                height: parent.height

                visible: displayText

                color: Constants.fontLightColor

                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignTop

                topPadding: 10

                font.pixelSize: 12
            }

            //留着画线
            Item {
                id: lineCanvas
                anchors.left: _text.right
                width: lineBorder
                height: parent.height
            }

            Column {

                id: paramColum

                width: parent.width - _text.width - lineBorder
                height: parent.height
                anchors.left: lineCanvas.right

                //间距
                Repeater {
                    id: paramRepeater

                    model: group

                    Loader {

                        id: signalParamBoxLoader
                        width: parent.width
                        height: elementHeight

                        sourceComponent: ParamBoxComponent {}
                    }
                }
            }
        }

        Component.onCompleted: {

            //初始化完后
            paramComponent.switchAllData()
        }
    }
}
