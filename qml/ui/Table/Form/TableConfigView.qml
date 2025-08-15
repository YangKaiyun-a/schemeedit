import QtQuick 2.15

TableConfigViewForm {

    id: tableConfigView

    saveIcon.onClicked: {

    }

    returnIcon.onClicked: {

        //暂时返回主页面
        mainScreen.backMainPage()
    }
}
