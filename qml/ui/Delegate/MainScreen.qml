

/*
This is a UI file (.ui.qml) that is intended to be edited in Qt Design Studio only.
It is supposed to be strictly declarative and only uses a subset of QML. If you edit
this file manually, you might introduce QML code that is not supported by Qt Design Studio.
Check out https://doc.qt.io/qtcreator/creator-quick-ui-forms.html for details on .ui.qml files.
*/
import QtQuick
import QtQuick.Controls
import Delegate.Process 1.0
import Delegate.Strategy 1.0
import Delegate.PCR 1.0
import View 1.0
import "./Layout"

Item {

    id: mainScreen

    signal backMainPage
    signal switchStackPage(var name)

    Loader {
        id: pageLoader
        anchors.fill: mainScreen
        //第一次加载主页面视图
        sourceComponent: mainScreenComponet
    }

    //stack主视图
    Component {
        id: mainEditViewComponent
        MainEditView {}
    }

    //主页面
    Component {
        id: mainScreenComponet
        MainScreenForm {

            //流程编辑器方案点击事件
            processBtn.onClicked: {
                switchToStackView("Process")
            }

            //策略点击事件
            strategyBtn.onClicked: {
                switchToStackView("Strategy")
            }

            //pcr编辑器
            pcrBtn.onClicked: {
                switchToStackView("PCR")
            }

            //table编辑器
            tableBtn.onClicked: {
                switchToStackView("Table")
            }
        }
    }

    Connections {
        target: mainScreen
        function onBackMainPage() {
            pageLoader.sourceComponent = mainScreenComponet
        }
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-31
     * @Creator          Nueck
     * @FuncPurpose      更改视图为stackView
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function switchToStackView(name) {
        if (dataBase.connected) {
            //切换页面
            pageLoader.sourceComponent = mainEditViewComponent
            mainScreen.switchStackPage(name)
        }
    }
}

/*##^##
Designer {
    D{i:0;autoSize:true;height:480;width:640}
}
##^##*/

