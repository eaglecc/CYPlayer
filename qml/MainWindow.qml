import QtQuick
import FluentUI
import "components"
import "global"

FluWindow {
    width: 1310
    height: 900
    minimumWidth: 668
    minimumHeight: 330
    visible: true
    title: qsTr("CYPlayer")

    showStayTop: true
    showDark: true
    launchMode: FluWindowType.SingleTask  // 单实例模式

    Component.onCompleted: {
        // 注册主窗口到全局 AppManager
        AppManager.mainWindow = this
        console.log("MainWindow 已注册到 AppManager")
    }

    // 主容器
    Item {
        anchors.fill: parent
        
        // 导航视图
        FluNavigationView {
            id: nav_view
            hideNavAppBar: true
            anchors {
                top: parent.top
                left: parent.left
                right: parent.right
                bottom: playerBar.top
            }

            // 绑定菜单数据
            items: MenuItems

            // 页面模式：NoStack省内存
            pageMode: FluNavigationViewType.NoStack

            Component.onCompleted: {
                // 注入 navigationView 引用
                MenuItems.navigationView = nav_view

                // 默认显示第一个页面
                setCurrentIndex(1)
            }
        }
        
        // 播放控制栏
        PlayerBar {
            id: playerBar
            anchors {
                left: parent.left
                right: parent.right
                bottom: parent.bottom
            }
            
            // 测试数据
            currentTime: 0
            totalTime: 180
            isPlaying: false
        }
    }
}
