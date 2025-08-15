import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import HcsciStyle

CusContentView {
    id: tableDetailsView
    width: 1920
    height: 1080
    border.color: Constants.greyBorder
    border.width: 2
    _text: "耗材选择"

    ColumnLayout {
        width: parent.width
        height: parent.height - _button.height - tableDetailsView.border.width * 2
        anchors.top: _button.bottom

        Item {
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.maximumHeight: 300
        }
        ConsumableMaterial {
            Layout.fillHeight: true
            Layout.fillWidth: true
            border.width: tableDetailsView.border.width
        }
    }
}
