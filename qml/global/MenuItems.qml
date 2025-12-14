pragma Singleton

import QtQuick
import FluentUI

FluObject {
    property var navigationView

    // 主页
    FluPaneItem {
        title: "主页"
        icon: FluentIcons.Home
        url: "qrc:/qt/qml/CYPlayer/qml/pages/HomePage.qml"
        onTap: {
            navigationView.push(url);
        }
    }

    // 视频库
    FluPaneItem {
        title: "视频库"
        icon: FluentIcons.Video
        url: "qrc:/qt/qml/CYPlayer/qml/pages/VideoPage.qml"
        onTap: {
            navigationView.push(url);
        }
    }

    // 设置页
    FluPaneItem {
        title: "设置"
        icon: FluentIcons.Settings
        url: "qrc:/qt/qml/CYPlayer/qml/pages/SettingsPage.qml"
        onTap: {
            navigationView.push(url);
        }
    }

    // 关于页
    FluPaneItem {
        title: "关于"
        icon: FluentIcons.Info
        url: "qrc:/qt/qml/CYPlayer/qml/pages/AboutPage.qml"
        onTap: {
            navigationView.push(url);
        }
    }
}
