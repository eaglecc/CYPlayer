import QtQuick
import FluentUI

FluScrollablePage {
    Column {
        spacing: 10
        FluText {
            text: "CYPlayer"
            font.pixelSize: 28
            font.bold: true
        }

        FluText {
            text: "版本：1.0.0"
            font.pixelSize: 16
        }

        FluText {
            text: "基于 FluentUI 构建"
            font.pixelSize: 14
            opacity: 0.6
        }
    }
}
