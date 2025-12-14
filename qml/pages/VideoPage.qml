import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import FluentUI
import "../components" as Components
import "../global" as Global

FluScrollablePage {
    id: page

    property var folderData: [
        {
            name: "Videos",
            path: "C:\\Users\\ChengYuchao\\Videos",
            items: [
                { title: "片头动画.mp4", duration: "00:18", resolution: "1080p", size: "24MB" },
                { title: "转场包.mov", duration: "00:42", resolution: "4K", size: "96MB" },
            ]
        },
        {
            name: "素材",
            path: "C:\\Users\\ChengYuchao\\Videos\\素材",
            items: [
                { title: "片头动画.mp4", duration: "00:18", resolution: "1080p", size: "24MB" },
                { title: "转场包.mov", duration: "00:42", resolution: "4K", size: "96MB" },
                { title: "航拍素材 01.mp4", duration: "03:24", resolution: "1080p", size: "120MB" },
                { title: "旅行剪辑 02.mov", duration: "05:12", resolution: "4K", size: "340MB" },
                { title: "课堂录屏 03.mkv", duration: "42:18", resolution: "720p", size: "680MB" },
                { title: "片头动画.mp4", duration: "00:18", resolution: "1080p", size: "24MB" },
                { title: "转场包.mov", duration: "00:42", resolution: "4K", size: "96MB" },
                { title: "航拍素材 01.mp4", duration: "03:24", resolution: "1080p", size: "120MB" },
                { title: "旅行剪辑 02.mov", duration: "05:12", resolution: "4K", size: "340MB" },
                { title: "课堂录屏 03.mkv", duration: "42:18", resolution: "720p", size: "680MB" },
            ]
        }
    ]

    // 页面内容
    ColumnLayout {
        width: parent.width
        spacing: 20
        
        // 顶部工具栏
        RowLayout {
            Layout.fillWidth: true
            Layout.leftMargin: 20
            Layout.rightMargin: 20
            Layout.topMargin: 10
            spacing: 12
            
            // 标签按钮组
            RowLayout {
                spacing: 12
                
                FluText {
                    text: "视频"
                    font.pixelSize: 40
                }

                FluTextButton {
                    text: "所有视频"
                    textColor: "black"
                    font.pixelSize: 16
                }
                
                FluTextButton {
                    text: "视频文件夹"
                    textColor: "black"
                    font.pixelSize: 16
                }
            }
            
            // 使用弹性空间推送右侧按钮
            Item { Layout.fillWidth: true }
            
            // 右侧工具按钮
            RowLayout {
                spacing: 8
                
                FluIconButton {
                    text: "添加文件夹"
                    iconSource: FluentIcons.NewFolder
                    display: Button.TextBesideIcon
                }
                
                FluComboBox {
                    width: 120
                    model: ["A-Z", "Z-A", "添加时间", "修改时间"]
                    currentIndex: 0
                    editable: false
                }
            }
        }
        
        // 视频文件夹列表
        ColumnLayout {
            Layout.fillWidth: true
            Layout.leftMargin: 20
            Layout.rightMargin: 20
            spacing: 12

            Repeater {
                model: page.folderData

                Components.FolderItem {
                    Layout.fillWidth: true
                    folderName: modelData.name
                    folderPath: modelData.path
                    itemsModel: modelData.items
                    // 处理视频项点击，打开播放器窗口
                    onItemClicked: function(itemData, index) {
                        var filePath = itemData && itemData.filePath ? itemData.filePath : (modelData.path + "\\" + (itemData.title || itemData.name || ""));
                        var title = (itemData && (itemData.title || itemData.name)) ? (itemData.title || itemData.name) : modelData.name;
                        
                        // 通过路由打开播放器窗口，传递参数
                        FluRouter.navigate("/videoPlayer", { 
                            videoPath: filePath, 
                            videoTitle: title 
                        })
                    }
                }
            }
        }
    }
}
