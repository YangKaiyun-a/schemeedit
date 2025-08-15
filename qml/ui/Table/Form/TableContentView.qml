

/*
This is a UI file (.ui.qml) that is intended to be edited in Qt Design Studio only.
It is supposed to be strictly declarative and only uses a subset of QML. If you edit
this file manually, you might introduce QML code that is not supported by Qt Design Studio.
Check out https://doc.qt.io/qtcreator/creator-quick-ui-forms.html for details on .ui.qml files.
*/
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts
import HcsciStyle

Item {

    id: tableContentView
    width: 1920
    height: 1080

    signal closeAllRectChecked

    property int chamberNum: 3

    SplitView {
        anchors.fill: parent

        handle: CusHanleLine {}

        Item {
            SplitView.fillWidth: true
            SplitView.fillHeight: true
            SplitView.minimumHeight: parent.height
            SplitView.minimumWidth: 800
            Rectangle {
                id: _rect
                width: parent.width - 40
                height: parent.height
                anchors.centerIn: parent
                color: Constants.bodyDeepBackground
                border.color: Constants.backBorder
                radius: 6

                RowLayout {
                    width: _rect.width - _rect.border.width * 2
                    height: _rect.height - _rect.border.width * 2
                    anchors.centerIn: _rect
                    spacing: 0

                    Repeater {
                        id: chamberRepeater

                        model: tableContentView.chamberNum

                        TableChamber {
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                            _radius: _rect.radius

                            Layout.maximumWidth: getMaxWidth()

                            //暂时写死，用于之后扩展
                            function getMaxWidth() {
                                switch (index) {
                                case 0:
                                    return parent.width * 2 / 3
                                case 1:
                                    return parent.width / 9
                                case 2:
                                    return parent.width * 2 / 9
                                }
                            }
                        }
                    }
                }
            }
        }

        TableDetailsView {
            SplitView.fillWidth: true
            SplitView.fillHeight: true
            SplitView.maximumWidth: 460
            SplitView.minimumWidth: 400
            SplitView.preferredWidth: 400
        }
    }
}
