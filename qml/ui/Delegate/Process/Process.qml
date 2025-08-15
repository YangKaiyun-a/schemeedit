import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts
import View.Process
import Logic
import HcsciStyle

Rectangle {

    id: process
    width: 1920
    height: 1080
    color: Constants.globalBackground

    //返回主页面的信号
    signal returnMain
    //弹窗
    signal popupWindow(string message, string text)

    property string popInfo: ""
    property bool isCloseWindow: false

    CusDialog {
        id: warningDialog
        width: 600
        height: 300
        //模态
        modal: true
        anchors.centerIn: parent
    }

    SplitView {
        id: splitView1
        anchors.fill: parent

        handle: CusHanleLine {
            implicitWidth: processLogic.isViewProcess ? 0 : 4
        }

        LeftSideManage {
            id: componentManage
            SplitView.preferredWidth: 340
            SplitView.minimumWidth: processLogic.isViewProcess ? 340 : 130
            consoleViewButton: consoleView.consoleTab
            SplitView.maximumWidth: processLogic.isViewProcess ? 340 : 560
        }

        ColumnLayout {

            SplitView.minimumWidth: 200
            SplitView.fillWidth: true
            SplitView.fillHeight: true

            Configuration {
                Layout.fillWidth: true
                Layout.minimumHeight: 80
            }

            SplitView {

                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.minimumHeight: 80

                handle: CusHanleLine {}

                SplitView {

                    id: splitView2

                    SplitView.minimumWidth: 600
                    SplitView.fillWidth: true
                    SplitView.fillHeight: true

                    orientation: Qt.Vertical

                    handle: CusHanleLine {}

                    ProcessEdit {
                        id: processEdit
                        SplitView.fillHeight: true
                        SplitView.fillWidth: true
                        SplitView.minimumHeight: 400
                    }
                    ConsoleView {
                        id: consoleView
                        SplitView.fillWidth: true
                        SplitView.minimumHeight: consoleHeader.height + consoleColumn.spacing
                        SplitView.preferredHeight: consoleHeader.height + consoleColumn.spacing
                    }
                }

                ParamDataView {
                    id: componentData
                    SplitView.preferredWidth: 360
                    SplitView.minimumWidth: 360
                    SplitView.maximumWidth: 450
                }
            }
        }
    }

    //关闭窗口关闭
    Connections {
        target: myWindow
        function onClosing(closeevent) {

            //CloseEvent的accepted设置为false就能忽略关闭窗口事件
            if (process.isCloseWindow)
                closeevent.accepted = true
            else if (!processLogic.isViewProcess) {
                closeevent.accepted = false
                process.popupWindow("即将关闭是否需要保存", "close")
            }
        }
    }

    //处理弹窗信号
    Connections {
        target: process
        function onPopupWindow(messages, text) {

            popInfo = text
            switch (text) {
            case "run":
            case "close":
            case "return":
                warningDialog.onlyConfirm = false
                break
            default:
                warningDialog.onlyConfirm = true
                break
            }
            warningDialog.message = messages
            warningDialog.open()
        }
        function onReturnMain() {
            //处理返回信号
            processTableLogic.initializeData()

            //停止运行Mqtt
            //如果在运行中
            if (mqttLogic.running)
                mqttLogic.stopServiceRun()

            mainEditViewForm.returnMainEdit()
            pageLoader.sourceComponent = processTable
        }
    }

    //处理弹窗选择信号的问题
    Connections {
        target: warningDialog
        function onAccepted() {
            //确认 保存后返回
            switch (popInfo) {
            case "run":
            case "return":
                //保存数据
                processTableLogic.saveNowRowData()
                //返回放到最后
                returnMain()
                break
            case "close":
                //保存数据
                processTableLogic.saveNowRowData()
                //关闭窗口
                isCloseWindow = true
                myWindow.close()
                break
            default:
                warningDialog.close()
            }
        }
        function onRejected() {

            switch (popInfo) {
            case "close":
            case "run":
                warningDialog.close()
                break
            default:
                returnMain()
            }
        }
    }

    //初始化根据是否需要加载数据
    Component.onCompleted: () => processTableLogic.loadProcessData()
}

/*##^##
Designer {
    D{i:0;formeditorZoom:0.25}
}
##^##*/

