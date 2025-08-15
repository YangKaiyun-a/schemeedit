import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import HcsciStyle

Item {
    id: outSiderField

    RowLayout {
        anchors.fill: parent

        TextField {
            id: field

            Layout.fillHeight: true
            Layout.fillWidth: true
            autoScroll: true
            selectByMouse: true
            font.pixelSize: fontPix
            color: Constants.fontLightColor
            enabled: _enable
            mouseSelectionMode: TextInput.SelectCharacters

            //添加只能输入限制
            validator: RegularExpressionValidator {
                regularExpression: /\d{0,5}(\.(\d{0,4}))?$/
            }

            property string tempText: ""

            onTextChanged: {

                if (!autoBtn.checked) {
                    tempText = text
                }

                contentData = text
            }

            Component.onCompleted: {

                let m_ratio
                if (typeof ratio === "undefined") {
                    m_ratio = 0
                } else {
                    m_ratio = ratio
                }

                //判断ratio值
                if (m_ratio === 0) {
                    text = textContent
                } else {
                    text = ratioText(m_ratio)
                }

                initialize = true
            }

            function ratioText(m_ratio) {
                var data = Number(textContent)
                var mytext = data / Math.pow(10, m_ratio)
                return mytext.toString()
            }
        }

        Row {

            id: _button
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.maximumWidth: autoBtn.width + spacing

            Button {
                id: autoBtn
                width: 40
                height: parent.height
                checkable: true
                enabled: _enable
                font.pixelSize: 10

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        autoBtn.mockClick()
                    }
                }
                onCheckedChanged: {
                    if (!checked) {

                        //将临时数据重新显示
                        field.text = field.tempText
                        //鼠标选择
                        field.selectByMouse = true
                        //打开可读
                        field.readOnly = false
                    }
                }

                function mockClick() {

                    autoBtn.checked = !autoBtn.checked
                    if (autoBtn.checked) {

                        field.text = autoText

                        field.readOnly = true
                        field.selectByMouse = false
                        //自动的默认值为0
                        contentData = autoValue
                    }
                }
            }

            Component.onCompleted: {

                let auto

                if (typeof OpenAutoBtn === "undefined") {
                    auto = false
                } else {
                    auto = OpenAutoBtn
                }

                if (typeof autoName === "undefined") {
                    autoBtn.text = ""
                } else {
                    autoBtn.text = autoName
                }

                autoBtn.visible = auto

                //按钮显示状态
                _button.visible = auto
            }
        }
    }

    Connections {
        target: paramComponent
        function onSwitchOtherData(m_index, m_model) {

            //判断当前的节点
            if (m_index !== index)
                return

            if (typeof m_model === "string") {
                field.text = m_model
            }
        }
    }
}
