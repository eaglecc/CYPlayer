import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import FluentUI

// 播放控制栏组件
Rectangle {
    id: control

    // 属性定义
    property bool isPlaying: false
    property bool isShuffle: false
    property int repeatMode: 0  // 0: 不循环, 1: 单曲循环, 2: 列表循环
    property real volume: 1.0
    property bool isMuted: false // 静音状态
    property real currentTime: 0
    property real totalTime: 0
    property string currentTitle: "Layout.preferredWidth 是 QML Layout 系统的核心属性之一，用于表达组件“希望的宽度”"

    height: 115
    color: FluTheme.dark ? Qt.rgba(32 / 255, 32 / 255, 32 / 255, 0.95) : Qt.rgba(243 / 255, 243 / 255, 243 / 255, 0.95)

    // 顶部分隔线
    Rectangle {
        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
        }
        height: 1
        color: FluTheme.dark ? Qt.rgba(80 / 255, 80 / 255, 80 / 255, 1) : Qt.rgba(200 / 255, 200 / 255, 200 / 255, 1)
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 5

        // 进度条区域
        RowLayout {
            Layout.fillWidth: true
            spacing: 10

            // 当前时间
            FluText {
                id: currentTimeText
                text: formatTime(control.currentTime)
                font.pixelSize: 12
                Layout.preferredWidth: 45
                horizontalAlignment: Text.AlignRight
            }

            // 进度滑块
            FluSlider {
                id: progressSlider
                Layout.fillWidth: true
                from: 0
                to: control.totalTime
                value: control.currentTime
                stepSize: 1
                tooltipEnabled: true

                onMoved: {
                    control.currentTime = value;
                    // 这里应该触发实际的播放位置改变
                }
            }

            // 总时长
            FluText {
                id: totalTimeText
                text: formatTime(control.totalTime)
                font.pixelSize: 12
                Layout.preferredWidth: 45
            }
        }

        // 控制按钮区域
        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            // 左侧：视频信息
            RowLayout {
                id: leftInfo
                anchors {
                    left: parent.left
                    verticalCenter: parent.verticalCenter
                }
                spacing: 10
                width: Math.max(0, Math.min(implicitWidth, (parent.width - centerControls.implicitWidth) / 2 - 12))
                clip: true

                Rectangle {
                    Layout.preferredWidth: 50
                    Layout.preferredHeight: 30
                    color: FluTheme.dark ? Qt.rgba(60 / 255, 60 / 255, 60 / 255, 1) : Qt.rgba(220 / 255, 220 / 255, 220 / 255, 1)
                    radius: 4

                    FluIcon {
                        anchors.centerIn: parent
                        iconSource: FluentIcons.Video
                        iconSize: 20
                    }
                }

                // 标题
                FluText {
                    text: control.currentTitle
                    Layout.fillWidth: true
                    elide: Text.ElideRight
                    font.pixelSize: 13
                }
            }

            // 中间：播放控制按钮（绝对居中，与左右宽度无关）
            RowLayout {
                id: centerControls
                anchors.centerIn: parent
                spacing: 5

                // 随机播放按钮
                FluIconButton {
                    iconSource: FluentIcons.Shuffle
                    iconSize: 16
                    iconColor: control.isShuffle ? FluTheme.primaryColor : (FluTheme.dark ? "#FFFFFF" : "#000000")
                    onClicked: control.isShuffle = !control.isShuffle
                }

                // 上一首按钮
                FluIconButton {
                    iconSource: FluentIcons.Previous
                    iconSize: 20
                    onClicked:
                    // 播放上一首
                    {}
                }

                // 播放/暂停按钮
                FluIconButton {
                    iconSource: control.isPlaying ? FluentIcons.Pause : FluentIcons.Play
                    iconSize: 24
                    Layout.preferredWidth: 45
                    Layout.preferredHeight: 45
                    radius: 22
                    hoverColor: FluTheme.primaryColor
                    pressedColor: Qt.darker(FluTheme.primaryColor, 1.1)
                    normalColor: FluTheme.primaryColor
                    iconColor: "#FFFFFF"
                    onClicked: {
                        control.isPlaying = !control.isPlaying;
                        // 这里应该触发实际的播放/暂停
                    }
                }

                // 下一首按钮
                FluIconButton {
                    iconSource: FluentIcons.Next
                    iconSize: 20
                    onClicked:
                    // 播放下一首
                    {}
                }

                // 循环模式按钮
                FluIconButton {
                    iconSource: {
                        switch (control.repeatMode) {
                        case 1:
                            return FluentIcons.RepeatOne;
                        case 2:
                            return FluentIcons.RepeatAll;
                        default:
                            return FluentIcons.Sync;
                        }
                    }
                    iconSize: 16
                    iconColor: control.repeatMode > 0 ? FluTheme.primaryColor : (FluTheme.dark ? "#FFFFFF" : "#000000")
                    onClicked: control.repeatMode = (control.repeatMode + 1) % 3
                }
            }

            // 右侧：音量控制和其他功能
            RowLayout {
                id: rightTools
                anchors {
                    right: parent.right
                    verticalCenter: parent.verticalCenter
                }
                spacing: 5
                width: Math.max(0, Math.min(implicitWidth, (parent.width - centerControls.implicitWidth) / 2 - 12))
                clip: true

                FluIconButton {
                    iconSource: {
                        if (control.isMuted || control.volume === 0) {
                            return FluentIcons.Volume0;
                        } else if (control.volume < 0.33) {
                            return FluentIcons.Volume1;
                        } else if (control.volume < 0.66) {
                            return FluentIcons.Volume2;
                        }
                        return FluentIcons.Volume3;
                    }
                    iconSize: 18
                    onClicked: control.isMuted = !control.isMuted
                }

                FluSlider {
                    id: volumeSlider
                    Layout.preferredWidth: 100
                    from: 0
                    to: 1
                    value: control.isMuted ? 0 : control.volume
                    stepSize: 0.01
                    tooltipEnabled: false
                    onMoved: {
                        control.volume = value;
                        control.isMuted = false;
                    }
                }

                FluIconButton {
                    iconSource: FluentIcons.List
                    iconSize: 18
                    onClicked:
                    // 显示播放列表
                    {}
                }

                FluIconButton {
                    iconSource: FluentIcons.FullScreen
                    iconSize: 18
                    onClicked:
                    // 切换全屏
                    {}
                }
            }
        }
    }

    // 格式化时间函数
    function formatTime(seconds) {
        if (isNaN(seconds) || seconds < 0) {
            return "0:00";
        }

        var hours = Math.floor(seconds / 3600);
        var minutes = Math.floor((seconds % 3600) / 60);
        var secs = Math.floor(seconds % 60);

        if (hours > 0) {
            return hours + ":" + (minutes < 10 ? "0" : "") + minutes + ":" + (secs < 10 ? "0" : "") + secs;
        } else {
            return minutes + ":" + (secs < 10 ? "0" : "") + secs;
        }
    }
}
