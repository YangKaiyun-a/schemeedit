import QtQuick
import QtQuick.Controls
import Logic
import DataBase
import HcsciStyle
import "./Login"

//主要视图的管理页面
Item {

    width: 1920
    height: 1080

    //数据库连接
    DataConnectObject {
        id: dataBase
    }

    //初始化登录业务
    LoginLogic {
        id: loginLogic
    }

    //使用loader加载页面，减少内存损耗
    Loader {
        id: mainPage
        anchors.fill: parent
        sourceComponent: loginPage
        asynchronous: true

        Component.onCompleted: {
            //连接数据库
            dataBase.connectDataBase()
        }
    }

    //自定义提示
    CusDialog {
        id: mainWarnDialog
        width: 600
        height: 300
        anchors.centerIn: parent
        onlyConfirm: true
        modal: true
    }

    //登录页面
    Component {
        id: loginPage
        Login {}
    }

    //主页面
    Component {
        id: mainScreenPage
        MainScreen {}
    }
}
/*##^##
Designer {
    D{i:0;autoSize:true;height:480;width:640}
}
##^##*/

