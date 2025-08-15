import QtQuick 6.2
import QtQuick.Controls
import QtQuick.Layouts

//自定义的Splithanle分割线
Rectangle {
    id: handleDelegate

    radius: 40
    implicitWidth: 4
    implicitHeight: 5
    color: SplitHandle.pressed ? "#9c9c9c" : (SplitHandle.hovered ? Qt.lighter("#bdd9d9", 2.0) : "transparent")
}
