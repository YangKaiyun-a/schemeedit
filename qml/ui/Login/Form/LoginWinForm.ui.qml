import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects

Item {
    id: root

    width: 570
    height: 400

    Rectangle {
        id: bgrect
        anchors.fill: parent
        radius: 10
        color: "#f1f2f2"
    }

    FastBlur {
        id: blur
        source: bgrect
        width: bgrect
        height: bgrect
    }

    property alias cancelBtn: cancelBtn
    property alias loginBtn: loginBtn
    Column {
        id: column
        spacing: 50
        anchors.verticalCenter: root.verticalCenter
        //加载组件
        Loader {
            id: userName
            width: 570
            height: 50
            anchors.horizontalCenter: parent.horizontalCenter
            sourceComponent: userEdit
            property string textContext: "账户"
            //默认模式
            property int echo: TextInput.Normal
        }
        Loader {
            id: password
            width: 570
            height: 50
            anchors.horizontalCenter: parent.horizontalCenter
            sourceComponent: userEdit
            property string textContext: "密码"
            //密码模式
            property int echo: TextInput.Password
        }
        Row {
            id: row
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 200
            Button {
                id: loginBtn
                width: 100
                height: 40
                text: "登录"
                font.pixelSize: 14
                Layout.leftMargin: 20
            }

            Button {
                id: cancelBtn
                width: 100
                height: 40
                text: "取消"
                font.pixelSize: 14
                Layout.rightMargin: 20
            }
        }
    }
    //用户名和密码统一组件
    Component {
        id: userEdit
        RowLayout {
            Text {
                id: text1
                Layout.fillWidth: true
                text: textContext
                font.pixelSize: 14
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                minimumPixelSize: 12
                font.weight: Font.Normal
            }

            TextField {
                Layout.fillWidth: true
                Layout.rightMargin: 40
                height: 40
                echoMode: echo
                //字符数量限制到100
                maximumLength: 100
            }
        }
    }
}

/*##^##
Designer {
    D{i:0;height:400;width:570}
}
##^##*/

