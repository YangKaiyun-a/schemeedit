import QtQuick
import View.Layout 1.0
import Delegate.Process 1.0
import Delegate.Strategy 1.0
import Delegate.Table 1.0
import Delegate.PCR 1.0

MainEditViewForm {
    id: mainEditViewForm

    signal returnMainEdit

    stackMenuRect.visible: true
    stackMenuRect.width: 300

    //初始化组件
    Component {
        id: processComponent
        ProcessManage {}
    }

    //策略页面
    Component {
        id: strategyComponent
        StrategyManage {}
    }

    //台面编辑器
    Component {
        id: tableComponent
        TableManage {}
    }

    //PCR编辑器
    Component {
        id: pcrComponent
        PCRManger {}
    }

    //首页按钮点击
    homeStack.onClicked: {
        //返回首页
        mainScreen.backMainPage()
    }

    //流程编辑
    processEditStack.onClicked: {
        stackPageLoader.sourceComponent = processComponent
    }

    //策略编辑
    strategyEditStack.onClicked: {
        stackPageLoader.sourceComponent = strategyComponent
    }

    //台面编辑
    tableEditStack.onClicked: {
        stackPageLoader.sourceComponent = tableComponent
    }

    //Pcr编辑
    pcrEditStack.onClicked: {
        stackPageLoader.sourceComponent = pcrComponent
    }

    Connections {
        target: mainScreen
        function onSwitchStackPage(loaderName) {

            switch (loaderName) {
            case "Process":
                processEditStack.checked = true
                stackPageLoader.sourceComponent = processComponent
                break
            case "Strategy":
                strategyEditStack.checked = true
                stackPageLoader.sourceComponent = strategyComponent
                break
            case "Table":
                tableEditStack.checked = true
                stackPageLoader.sourceComponent = tableComponent
                break
            case "PCR":
                pcrEditStack.checked = true
                stackPageLoader.sourceComponent = pcrComponent
                break
            }
        }
    }

    Connections {
        target: mainEditViewForm
        function onReturnMainEdit() {
            stackMenuRect.width = 300
            stackMenuRect.visible = true
        }
    }


    /*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-31
     * @Creator          Nueck
     * @FuncPurpose      切换其他页面
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
    function switchEditPage() {
        stackMenuRect.width = 0
        stackMenuRect.visible = false
    }
}
