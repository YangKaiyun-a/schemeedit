import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import HcsciStyle

Item {

    id: processTable

    implicitWidth: 1920
    implicitHeight: 1080

    ProcessTableView {
        id: processListComponent
        width: parent.width - 40
        height: parent.height * 6 / 7
        anchors.centerIn: parent
    }
}
