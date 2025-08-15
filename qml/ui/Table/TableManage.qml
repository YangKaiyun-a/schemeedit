import QtQuick
import Logic

Item {

    //初始化台面业务
    TableLogic {
        id: tableLogic
    }

    Loader {
        id: tableLoader
        anchors.fill: parent
        sourceComponent: TableViewTable {}
    }

    //    Component.onCompleted: {
    //        mainEditViewForm.switchEditPage()
    //    }
}
