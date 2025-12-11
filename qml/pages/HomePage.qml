import QtQuick
import QtQuick.Controls
import FluentUI

FluScrollablePage {
    title: "首页"

    Column {
        spacing: 20
        // anchors.centerIn: parent

        FluText {
            text: "欢迎使用我的应用"
            font.pixelSize: 32
            font.bold: true
        }

        FluButton {
            text: "点击我"
            onClicked: {
                showSuccess("按钮被点击了！")
            }
        }


    }
}
