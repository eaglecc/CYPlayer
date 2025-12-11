import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import FluentUI

Item {
    id: root

    property string folderName: ""
    property string folderPath: ""
    property var itemsModel: []

    property bool expanded: false
    property int fileCount: (itemsModel && itemsModel.length) ? itemsModel.length : 0
    property int minTileWidth: 220
    property int selectedIndex: -1  // 当前选中项的索引，-1表示未选中

    // 信号：当视频项被选中时触发
    signal itemClicked(var itemData, int index)

    width: parent ? parent.width : 0
    implicitHeight: container.implicitHeight

    Column {
        id: container
        width: parent.width
        spacing: 8

        // 文件头信息，可点击展开或收起内容
        Rectangle {
            id: headerRect
            width: parent.width
            height: 56
            radius: 6
            color: mouseArea.containsMouse ? (FluTheme.dark ? Qt.rgba(1, 1, 1, 0.05) : Qt.rgba(0, 0, 0, 0.03)) : "transparent"
            border.color: FluTheme.dark ? Qt.rgba(1, 1, 1, 0.08) : Qt.rgba(0, 0, 0, 0.08)
            border.width: 1

            MouseArea {
                id: mouseArea
                anchors.fill: parent
                hoverEnabled: true
                onClicked: root.expanded = !root.expanded
            }

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 16
                anchors.rightMargin: 16
                spacing: 16

                FluIcon {
                    Layout.preferredWidth: 16
                    Layout.alignment: Qt.AlignVCenter
                    iconSource: FluentIcons.ChevronDown
                    iconSize: 14
                    rotation: root.expanded ? 0 : -90

                    Behavior on rotation {
                        NumberAnimation {
                            duration: 150
                            easing.type: Easing.OutCubic
                        }
                    }
                }

                FluIcon {
                    Layout.preferredWidth: 20
                    Layout.alignment: Qt.AlignVCenter
                    iconSource: FluentIcons.FolderHorizontal
                    iconSize: 20
                    iconColor: FluTheme.dark ? Qt.rgba(1, 1, 1, 0.8) : Qt.rgba(0, 0, 0, 0.7)
                }

                // 中间文字区域 - 自适应宽度,靠左对齐
                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignVCenter
                    spacing: 2

                    FluText {
                        text: root.folderName
                        font.pixelSize: 14
                        font.weight: Font.Medium
                    }

                    FluText {
                        text: root.folderPath
                        font.pixelSize: 12
                        opacity: 0.6
                        elide: Text.ElideRight
                        Layout.fillWidth: true
                    }
                }

                // 右侧内容组 - 固定宽度确保对齐
                FluText {
                    Layout.preferredWidth: 60
                    Layout.alignment: Qt.AlignVCenter
                    text: root.fileCount + " 个文件"
                    font.pixelSize: 13
                    opacity: 0.7
                    horizontalAlignment: Text.AlignLeft
                }

                FluIconButton {
                    Layout.preferredWidth: 32
                    Layout.preferredHeight: 32
                    Layout.alignment: Qt.AlignVCenter
                    iconSource: FluentIcons.More
                    iconSize: 16
                }
            }
        }

        // 可展开收起的内容区域
        Item {
            id: contentArea
            width: parent.width
            height: root.expanded ? contentBody.implicitHeight + 16 : 0
            visible: root.expanded || height > 0
            clip: true

            Behavior on height {
                NumberAnimation {
                    duration: 200
                    easing.type: Easing.OutCubic
                }
            }

            // 背景
            Rectangle {
                id: contentFrame
                anchors {
                    fill: parent
                    leftMargin: 20
                }
                radius: 4
                color: FluTheme.dark ? Qt.rgba(1, 1, 1, 0.03) : Qt.rgba(0, 0, 0, 0.02)
                border.color: FluTheme.dark ? Qt.rgba(1, 1, 1, 0.05) : Qt.rgba(0, 0, 0, 0.05)
                border.width: 1
            }

            ColumnLayout {
                id: contentBody
                anchors.fill: contentFrame
                anchors.margins: 12
                spacing: 12

                Flow {
                    id: flowLayout
                    Layout.fillWidth: true
                    spacing: 12
                    visible: root.itemsModel && root.itemsModel.length > 0

                    Repeater {
                        model: root.itemsModel || []

                        delegate: Rectangle {
                            id: videoCard
                            width: root.minTileWidth
                            height: 180
                            radius: 8
                            color: {
                                if (isSelected) {
                                    return FluTheme.dark ? Qt.rgba(0.2, 0.4, 0.8, 0.2) : Qt.rgba(0.3, 0.5, 0.9, 0.12)
                                }
                                if (cardMouseArea.containsMouse) {
                                    return FluTheme.dark ? Qt.rgba(0.3, 0.5, 0.9, 0.1) : Qt.rgba(0.4, 0.6, 1.0, 0.08)
                                }
                                return FluTheme.dark ? Qt.rgba(1, 1, 1, 0.02) : Qt.rgba(0, 0, 0, 0.01)
                            }
                            border.color: {
                                if (isSelected) {
                                    return FluTheme.primaryColor
                                }
                                if (cardMouseArea.containsMouse) {
                                    return FluTheme.dark ? Qt.rgba(0.4, 0.6, 1.0, 0.3) : Qt.rgba(0.3, 0.5, 0.9, 0.25)
                                }
                                return FluTheme.dark ? Qt.rgba(1, 1, 1, 0.07) : Qt.rgba(0, 0, 0, 0.07)
                            }
                            border.width: isSelected ? 2 : 1
                            clip: true

                            property var itemData: modelData
                            property int itemIndex: index
                            property bool isSelected: root.selectedIndex === index
                            // 从 itemData 中提取视频封面图片的路径
                            // 优先级: cover > thumbnail 缩略图 > poster 海报 > 空字符串
                            property string coverSource: itemData && (itemData.cover || itemData.thumbnail || itemData.poster || "")

                            Behavior on color {
                                ColorAnimation { duration: 150 }
                            }

                            Behavior on border.color {
                                ColorAnimation { duration: 150 }
                            }

                            Behavior on border.width {
                                NumberAnimation { duration: 150 }
                            }

                            MouseArea {
                                id: cardMouseArea
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    root.selectedIndex = videoCard.itemIndex
                                    root.itemClicked(videoCard.itemData, videoCard.itemIndex)
                                }
                            }

                            ColumnLayout {
                                anchors.fill: parent
                                spacing: 8

                                // 封面区域
                                Item {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 110

                                    // 封面图片或占位图标
                                    Image {
                                        anchors.fill: parent
                                        source: coverSource
                                        asynchronous: true
                                        fillMode: Image.PreserveAspectCrop
                                        visible: source !== ""
                                        smooth: true
                                    }

                                    Rectangle {
                                        anchors.fill: parent
                                        color: FluTheme.dark ? Qt.rgba(1, 1, 1, 0.03) : Qt.rgba(0, 0, 0, 0.03)
                                        visible: coverSource === "" // 占位背景

                                        FluIcon {
                                            anchors.centerIn: parent
                                            iconSource: FluentIcons.Video
                                            iconSize: 28
                                            iconColor: FluTheme.primaryColor
                                            opacity: 0.8
                                        }
                                    }
                                }
                                // 文字信息区域
                                ColumnLayout {
                                    Layout.fillWidth: true
                                    Layout.margins: 10
                                    spacing: 4

                                    FluText {
                                        text: itemData && (itemData.title || itemData.name) ? (itemData.title || itemData.name) : "未命名"
                                        Layout.fillWidth: true
                                        elide: Text.ElideRight
                                        font.pixelSize: 13
                                        font.weight: Font.Medium
                                    }

                                    FluText {
                                        Layout.fillWidth: true
                                        font.pixelSize: 12
                                        opacity: 0.7
                                        wrapMode: Text.NoWrap
                                        elide: Text.ElideRight
                                        text: {
                                            var parts = [];
                                            if (itemData && itemData.duration)
                                                parts.push(itemData.duration);
                                            if (itemData && itemData.resolution)
                                                parts.push(itemData.resolution);
                                            if (itemData && itemData.size)
                                                parts.push(itemData.size);
                                            if (parts.length === 0 && itemData && itemData.path)
                                                parts.push(itemData.path);
                                            return parts.join(" · ");
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignHCenter
                    spacing: 8
                    visible: !(root.itemsModel && root.itemsModel.length > 0)

                    FluIcon {
                        Layout.alignment: Qt.AlignHCenter
                        iconSource: FluentIcons.VideoSolid
                        iconSize: 24
                        opacity: 0.3
                    }

                    FluText {
                        Layout.alignment: Qt.AlignHCenter
                        text: "暂无视频文件"
                        opacity: 0.5
                    }
                }
            }
        }
    }
}
