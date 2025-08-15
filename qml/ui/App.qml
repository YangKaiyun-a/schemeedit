import QtQuick
import QtQuick.Controls
import HcsciStyle

//窗口属性的配置文件
ApplicationWindow {

    id: myWindow

    //设置窗口化时候的窗口大小
    width: Constants.width * 3 / 4
    height: Constants.height * 3 / 4

    minimumWidth: Constants.width * 3 / 4

    minimumHeight: Constants.height * 3 / 4

    visible: true
    title: "SchemeEdit"

    //默认启动时最大化
    visibility: "Maximized"

    Main {
        width: myWindow.width
        height: myWindow.height
    }
}
