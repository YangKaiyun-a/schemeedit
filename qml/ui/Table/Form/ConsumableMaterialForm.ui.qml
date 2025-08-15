import QtQuick 2.15
import HcsciStyle
import QtQuick.Layouts

Rectangle {
    id: root
    color: Constants.bodyDeepBackground
    border.width: 1
    property alias loadBtn: loadBtn
    property alias clearBtn: clearBtn
    border.color: Constants.greyBorder

    ColumnLayout {
        anchors.fill: parent

        Rectangle {
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.maximumHeight: 40
            color: "transparent"
            border.width: root.border.width
            border.color: Constants.greyBorder

            Text {
                text: qsTr("耗材")
                anchors.fill: parent
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                color: Constants.fontLightColor
            }
        }

        Item {
            Layout.fillHeight: true
            Layout.fillWidth: true
        }

        RowLayout {
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.maximumHeight: 40

            Button {
                id: clearBtn
                Layout.fillHeight: true
                Layout.fillWidth: true
                text: "清除"
            }
            Button {
                id: loadBtn
                Layout.fillHeight: true
                Layout.fillWidth: true
                text: "装载"
            }
        }
    }
}
