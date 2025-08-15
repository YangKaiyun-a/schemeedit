import QtQuick 2.15
import QtQuick.Controls 2.15
import View.Process 1.0
import HcsciStyle 1.0
import Backend 1.0

CombineForm {

    combine.model: actionModel
    combine.delegate: actionDelegate

    //model数据
    ListModel {
        id: actionModel

        ListElement {
            c_node: "吹打移液"
        }
        ListElement {
            c_node: "丢吸头弃废"
        }
        ListElement {
            c_node: "吸液"
        }
        ListElement {
            c_node: "喷液"
        }
        ListElement {
            c_node: "吹打"
        }
    }

    //代理层
    Component {
        id: actionDelegate
        Button {
            required property int index
            required property string c_node
            width: 90
            height: 40
            text: c_node
            onClicked: {
                console.log(c_node, index)
            }
        }
    }

    Component.onCompleted: {

    }
}
