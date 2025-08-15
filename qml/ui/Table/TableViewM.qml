import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts
import "./Form"

Item {
    width: 1920
    height: 1080

    ColumnLayout {
        width: parent.width - 40
        height: parent.height - 60
        anchors.centerIn: parent
        spacing: 20
        TableConfigView {
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.maximumHeight: 40
        }

        TableContentView {
            Layout.fillHeight: true
            Layout.fillWidth: true
        }
    }
}
