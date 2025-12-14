import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtMultimedia
import FluentUI

FluWindow {
    id: page
    width: 1280
    height: 720
    minimumWidth: 800
    minimumHeight: 450
    title: videoTitle || "视频播放器"
    launchMode: FluWindowType.Standard

    // 接收路由参数
    property string videoPath: ""
    property string videoTitle: "视频播放器"

    // 窗口状态
    property bool isFullScreen: false

    // 鼠标控制
    property bool showControls: true
    property int hideControlsTimer: 0

    Component.onCompleted: {
        // 隐藏主窗口
        console.log("VideoPlayerPage videoPath:", videoPath)
        console.log("VideoPlayerPage videoTitle:", videoTitle)
        console.log("AppManager.mainWindow:", AppManager.mainWindow)
        
        AppManager.hideMainWindow()
        
        // 加载视频
        if (videoPath) {
            mediaPlayer.source = "file:///" + videoPath
            mediaPlayer.play()
        }
    }

    onClosing: {
        // 恢复主窗口
        console.log("VideoPlayerPage 正在关闭，恢复主窗口")
        AppManager.showMainWindow()
    }

    // 背景
    Rectangle {
        anchors.fill: parent
        color: "black"

        // 视频输出
        VideoOutput {
            id: videoOutput
            anchors.fill: parent
            fillMode: VideoOutput.PreserveAspectFit

            // 鼠标区域
            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                
                onClicked: {
                    // 点击播放/暂停
                    if (mediaPlayer.playbackState === MediaPlayer.PlayingState) {
                        mediaPlayer.pause()
                    } else {
                        mediaPlayer.play()
                    }
                }

                onDoubleClicked: {
                    // 双击全屏
                    toggleFullScreen()
                }

                onPositionChanged: {
                    // 鼠标移动显示控制栏
                    showControls = true
                    hideControlsTimer = 3000
                }
            }
        }

        // 加载指示器
        FluProgressRing {
            anchors.centerIn: parent
            visible: mediaPlayer.playbackState === MediaPlayer.PlayingState && mediaPlayer.bufferProgress < 1.0
        }

        // 控制栏
        Rectangle {
            id: controlBar
            anchors {
                left: parent.left
                right: parent.right
                bottom: parent.bottom
            }
            height: 120
            color: Qt.rgba(0, 0, 0, 0.7)
            visible: showControls || mediaPlayer.playbackState !== MediaPlayer.PlayingState

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 15
                spacing: 10

                // 进度条
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    FluText {
                        text: formatTime(mediaPlayer.position)
                        color: "white"
                        font.pixelSize: 12
                    }

                    Slider {
                        id: progressSlider
                        Layout.fillWidth: true
                        from: 0
                        to: mediaPlayer.duration
                        value: mediaPlayer.position
                        
                        onMoved: {
                            mediaPlayer.position = value
                        }

                        background: Rectangle {
                            x: progressSlider.leftPadding
                            y: progressSlider.topPadding + progressSlider.availableHeight / 2 - height / 2
                            width: progressSlider.availableWidth
                            height: 4
                            radius: 2
                            color: "#404040"

                            Rectangle {
                                width: progressSlider.visualPosition * parent.width
                                height: parent.height
                                color: FluTheme.primaryColor
                                radius: 2
                            }
                        }

                        handle: Rectangle {
                            x: progressSlider.leftPadding + progressSlider.visualPosition * (progressSlider.availableWidth - width)
                            y: progressSlider.topPadding + progressSlider.availableHeight / 2 - height / 2
                            width: 14
                            height: 14
                            radius: 7
                            color: progressSlider.pressed ? "white" : FluTheme.primaryColor
                        }
                    }

                    FluText {
                        text: formatTime(mediaPlayer.duration)
                        color: "white"
                        font.pixelSize: 12
                    }
                }

                // 控制按钮
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    // 播放/暂停按钮
                    FluIconButton {
                        iconSource: mediaPlayer.playbackState === MediaPlayer.PlayingState ? FluentIcons.Pause : FluentIcons.Play
                        iconSize: 20
                        onClicked: {
                            if (mediaPlayer.playbackState === MediaPlayer.PlayingState) {
                                mediaPlayer.pause()
                            } else {
                                mediaPlayer.play()
                            }
                        }
                    }

                    // 音量控制
                    FluIconButton {
                        iconSource: audioOutput.muted ? FluentIcons.Mute : FluentIcons.Volume
                        iconSize: 18
                        onClicked: {
                            audioOutput.muted = !audioOutput.muted
                        }
                    }

                    Slider {
                        id: volumeSlider
                        Layout.preferredWidth: 100
                        from: 0
                        to: 1
                        value: audioOutput.volume
                        
                        onMoved: {
                            audioOutput.volume = value
                            audioOutput.muted = false
                        }

                        background: Rectangle {
                            x: volumeSlider.leftPadding
                            y: volumeSlider.topPadding + volumeSlider.availableHeight / 2 - height / 2
                            width: volumeSlider.availableWidth
                            height: 4
                            radius: 2
                            color: "#404040"

                            Rectangle {
                                width: volumeSlider.visualPosition * parent.width
                                height: parent.height
                                color: "white"
                                radius: 2
                            }
                        }

                        handle: Rectangle {
                            x: volumeSlider.leftPadding + volumeSlider.visualPosition * (volumeSlider.availableWidth - width)
                            y: volumeSlider.topPadding + volumeSlider.availableHeight / 2 - height / 2
                            width: 12
                            height: 12
                            radius: 6
                            color: "white"
                        }
                    }

                    FluText {
                        text: videoTitle
                        color: "white"
                        font.pixelSize: 14
                        Layout.fillWidth: true
                        elide: Text.ElideRight
                    }

                    Item { Layout.fillWidth: true }

                    // 全屏按钮
                    FluIconButton {
                        iconSource: isFullScreen ? FluentIcons.BackToWindow : FluentIcons.FullScreen
                        iconSize: 18
                        onClicked: toggleFullScreen()
                    }
                }
            }
        }
    }

    // 媒体播放器
    MediaPlayer {
        id: mediaPlayer
        videoOutput: videoOutput
        audioOutput: AudioOutput {
            id: audioOutput
            volume: 0.5
        }

        onErrorOccurred: function(error, errorString) {
            console.error("播放错误:", errorString)
        }
    }

    // 自动隐藏控制栏定时器
    Timer {
        interval: 100
        running: hideControlsTimer > 0
        repeat: true
        onTriggered: {
            hideControlsTimer -= 100
            if (hideControlsTimer <= 0) {
                showControls = false
            }
        }
    }

    // 辅助函数
    function formatTime(milliseconds) {
        var seconds = Math.floor(milliseconds / 1000)
        var minutes = Math.floor(seconds / 60)
        var hours = Math.floor(minutes / 60)
        
        seconds = seconds % 60
        minutes = minutes % 60
        
        if (hours > 0) {
            return hours + ":" + padZero(minutes) + ":" + padZero(seconds)
        }
        return minutes + ":" + padZero(seconds)
    }

    function padZero(num) {
        return num < 10 ? "0" + num : num
    }

    function toggleFullScreen() {
        if (isFullScreen) {
            showNormal()
            isFullScreen = false
        } else {
            showFullScreen()
            isFullScreen = true
        }
    }
}
