import QtQuick 6.2
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 6.2

RoundButton {
    id: control
    width: 30
    height: 30
    checked: false

    background: Rectangle {
        implicitWidth: 32
        implicitHeight: 32
        visible: !control.flat || control.down || control.checked

        radius: control.radius
        color: control.checked ? "green" : "red"

        Rectangle {
            x: 1
            y: 1
            width: parent.width - 2
            height: parent.height - 2
            color: "transparent"
            radius: control.radius
        }
    }
}
