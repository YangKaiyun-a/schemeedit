import QtQuick
import View.Login

Item {

    id: loginForm

    Rectangle {
        anchors.fill: parent
    }

    //中间添加登录窗口
    LoginWinForm {

        id: loginWinForm
        anchors.horizontalCenter: loginForm.horizontalCenter
        anchors.verticalCenter: loginForm.verticalCenter

        //登录按钮点击的验证
        loginBtn.onClicked: login()

        //回车
        Keys.onReturnPressed: login()

        //获得焦点
        Component.onCompleted: {
            loginWinForm.forceActiveFocus()
        }
    }

    //登录
    function login() {
        if (dataBase.connected) {
            loginLogic.login()
        } else {
            mainWarnDialog.message = "数据库没有连接"
            mainWarnDialog.open()
        }
    }

    //登录成功失败处理事件
    Connections {
        target: loginLogic
        function onFailure(string) {}

        function onSuccess() {
            mainPage.sourceComponent = mainScreenPage
        }
    }

    //全局弹窗
    Connections {
        target: mainWarnDialog
        function onAccepted() {
            mainWarnDialog.close()
        }
    }

    Component.onCompleted: {
        //连接数据库
        dataBase.connectDataBase()
    }
}
