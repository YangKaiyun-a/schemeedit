pragma Singleton

import QtQuick 6.2

QtObject {

    //使用桌面的窗口大小，只加载一次
    readonly property int width: Screen.width
    readonly property int height: Screen.height

    readonly property int buttonWidth: 80
    readonly property int buttonHeight: 35

    //用于配置全局颜色

    //全局主体色彩
    readonly property color globalBackground: "#3e3e3e"

    //组件主体背景色
    readonly property color bodyBackground: "#4a4a4a"

    //组件主体背景深色
    readonly property color bodyDeepBackground: "#353535"

    //组件黑色边框
    readonly property color backBorder: "#090909"

    //节点按钮颜色
    readonly property color unclickedButtonColor: "#bdd9d9"

    //节点选中边缘样式
    readonly property color clickedButtonBorderColor: "#29b4b4"

    //admin标签颜色
    readonly property Gradient adminHeadGradientColor: Gradient {
        orientation: Gradient.Horizontal

        GradientStop {
            position: 0
            color: "#ff393939"
        }

        GradientStop {
            position: 0.48
            color: "#ff167c8a"
        }

        GradientStop {
            position: 1
            color: "#ff383a3a"
        }
    }

    //组件标题渐变
    readonly property Gradient hearGradientColor: Gradient {
        orientation: Gradient.Horizontal
        GradientStop {
            position: 0
            color: "#177b89"
        }
        GradientStop {
            position: 1
            color: "#444545"
        }
    }

    //按钮悬停垂直渐变
    readonly property Gradient buttonHoverGradientColor: Gradient {
        GradientStop {
            position: 0
            color: "#2ab1b1"
        }

        GradientStop {
            position: 1
            color: "#147d7d"
        }
        orientation: Gradient.Vertical
    }

    //选择点击时候
    readonly property Gradient buttonClickedGradientColor: Gradient {
        GradientStop {
            position: 0
            color: "#2ab1b1"
        }

        GradientStop {
            position: 1
            color: "#147d7d"
        }
        orientation: Gradient.Vertical
    }

    //按下的时候
    readonly property Gradient buttonDownGradientColor: Gradient {
        GradientStop {
            position: 0
            color: "#0f4a4a"
        }

        GradientStop {
            position: 1
            color: "#118080"
        }
        orientation: Gradient.Vertical
    }

    //没有点击时候
    readonly property Gradient buttonUnClickedGradientColor: Gradient {
        GradientStop {
            position: 0
            color: "#dcdcdc"
        }

        GradientStop {
            position: 1
            color: "#acacac"
        }
        orientation: Gradient.Vertical
    }

    //禁止时候
    readonly property Gradient buttonUnEnableGradientColor: Gradient {
        GradientStop {
            position: 0
            color: "#dcdcdc"
        }

        GradientStop {
            position: 1
            color: "#acacac"
        }
        orientation: Gradient.Vertical
    }

    //组件灰色边框
    readonly property color greyBorder: "#636363"

    //字体颜色（浅色）
    readonly property color fontLightColor: "#e3e3e3"

    //字体黑色
    readonly property color fontBackColor: "#000000"

    //选中后字体颜色
    readonly property color clickedFontLightColor: "#008a8a"

    //stack字体选中颜色
    readonly property color stackClickedFontColor: "#3edeea"

    //stack选中后颜色
    readonly property color stackClickedColor: "#4e6e6e"

    //stack悬停后颜色
    readonly property color stackHoverColor: "#5a8080"

    //表格中头的边缘
    readonly property color tableHeadBorderColor: "#455f5f"

    //表格中头背景色
    readonly property color tableHeadbgColor: "#354444"

    //表格中间隔背景色
    readonly property color tableItemiIntervalBgColor: "#424242"

    //表格点击背景色
    readonly property color tableItemCheckedBgColor: "#4e6e6e"

    //腔室head
    readonly property Gradient chamberheadGradientColor: Gradient {
        GradientStop {
            position: 0
            color: "#2f3737"
        }

        GradientStop {
            position: 0.48
            color: "#4d4f4f"
        }

        GradientStop {
            position: 1
            color: "#2f3737"
        }
        orientation: Gradient.Horizontal
    }
}
