import QtQuick
import QtQuick.Layouts

//96
GridView {
    id: tableGridView

    clip: true
    boundsMovement: Flickable.StopAtBounds
    boundsBehavior: Flickable.DragAndOvershootBounds

    cellWidth: tableGridView.width / 96
    cellHeight: tableGridView.height / 54

    model: 96 * 54

    delegate: Rectangle {
        width: cellWidth
        height: cellHeight
        color: "transparent"
    }

    Grid {
        id: grid
        anchors.fill: parent
        columns: 4
        rows: 4

        move: Transition {
            PropertyAnimation {
                property: "opacity"
                from: 0
                to: 1
                duration: 200
            }
        }

        TableCusRect {

            width: cellWidth * 16
            height: cellHeight * 16
        }
        TableCusRect {

            width: cellWidth * 16
            height: cellHeight * 16
        }
        TableCusRect {

            width: cellWidth * 16
            height: cellHeight * 16
        }
        TableCusRect {

            width: cellWidth * 16
            height: cellHeight * 16
        }
    }
}
