pragma Singleton
import QtQuick

QtObject {
    id: appManager
    
    // 主窗口引用
    property var mainWindow: null
    
    // 窗口管理函数
    function hideMainWindow() {
        if (mainWindow) {
            console.log("隐藏主窗口")
            mainWindow.visible = false
        } else {
            console.warn("主窗口引用不存在")
        }
    }
    
    function showMainWindow() {
        if (mainWindow) {
            console.log("显示主窗口")
            mainWindow.visible = true
            mainWindow.raise()
            mainWindow.requestActivate()
        } else {
            console.warn("主窗口引用不存在")
        }
    }
}
