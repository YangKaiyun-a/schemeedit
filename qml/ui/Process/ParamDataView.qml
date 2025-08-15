import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import HcsciStyle
import "./Form"

Rectangle {

    id: paramDataView

    color: Constants.bodyBackground

    //刷新下拉菜单数据
    signal refreshComBoxModel

    //两端间距
    readonly property int bothBorder: 20

    //ListView和标题的间距
    readonly property int listViewTopMargin: 20
    Rectangle {

        id: header
        width: parent.width
        height: 40
        color: Constants.bodyBackground
        border.color: Constants.greyBorder
        gradient: Constants.hearGradientColor
        layer.enabled: true
        layer.textureMirroring: ShaderEffectSource.MirrorHorizontally

        Text {
            id: paramText
            text: qsTr("参数")
            anchors.fill: parent
            horizontalAlignment: Text.AlignLeft
            verticalAlignment: Text.AlignVCenter
            font.pixelSize: 12
            leftPadding: 20
        }
    }

    ListView {
        id: paramListView
        cacheBuffer: 1080
        clip: true
        width: parent.width - bothBorder * 2
        height: parent.height - listViewTopMargin - header.height
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: header.bottom
        anchors.topMargin: listViewTopMargin
        boundsMovement: Flickable.StopAtBounds
        boundsBehavior: Flickable.DragAndOvershootBounds
        model: processLogic.nodeDataModel
        delegate: ParamComponent {}
    }
}
