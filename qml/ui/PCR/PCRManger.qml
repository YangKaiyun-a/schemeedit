import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Logic
import "./Form"

Item {

    id: pcrManger

    PCRLogic {
        id: pcrLogic
    }

    MouseArea {
        anchors.fill: parent
        onClicked: pcrManger.forceActiveFocus()
    }

    Loader {
        id: pcrLoader
        anchors.fill: parent
        sourceComponent: pcrTableViewComponent
    }

    //pcr编辑视图
    Component {
        id: pcrEditViewComponent
        PCREditView {}
    }

    //pcrTable视图
    Component {
        id: pcrTableViewComponent
        PCRTableView {}
    }

    Connections {
        target: mainEditViewForm
        function onReturnMainEdit(name) {
            pcrLoader.sourceComponent = pcrTableViewComponent
        }
    }
}
