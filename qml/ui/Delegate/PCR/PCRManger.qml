import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import View.PCR
import Logic

Item {

    id: pcrManger

    PCRLogic {
        id: pcrLogic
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
        PCRTableView {
            id: pcrTablesView
        }
    }

    Connections {
        target: mainEditViewForm
        function onReturnMainEdit(name) {
            pcrLoader.sourceComponent = pcrTableViewComponent
        }
    }
}
