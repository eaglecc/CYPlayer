import QtQuick
import FluentUI

FluLauncher {
    id: app

    Component.onCompleted: {
        FluApp.init(app)
        FluApp.useSystemAppBar = false
        FluTheme.animationEnabled = true
        FluTheme.nativeText = true

        FluRouter.routes = {
            "/": "qrc:/qt/qml/CYPlayer/qml/MainWindow.qml"
        }
        FluRouter.navigate("/")
    }
}
