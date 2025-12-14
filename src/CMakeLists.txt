# ViewModel
set(VIEWMODEL_SOURCES

)

# 控制器模块
set(CONTROLLER_SOURCES
    ${CMAKE_CURRENT_SOURCE_DIR}/controller/videocontroller.cpp
    ${CMAKE_CURRENT_SOURCE_DIR}/controller/videocontroller.h
)

# # 音频模块
# set(AUDIO_SOURCES
#     # audio/audioengine.cpp
#     # audio/auddioengine.h
# )

# # 核心模块
# set(CORE_SOURCES
#     # core/player.cpp
#     # core/player.h
# )

# # FFmpeg 模块
# set(FFMPEG_SOURCES
#     # ffmpeg/decoder.cpp
#     # ffmpeg/decoder.h
# )

# # 渲染模块
# set(RENDER_SOURCES
#     # render/videorenderer.cpp
#     # render/videorenderer.h
# )

# # 工具模块
# set(UTILS_SOURCES
#     # utils/logger.cpp
#     # utils/logger.h
# )

# 将所有源文件添加到父作用域
set(SRC_FILES
    ${VIEWMODEL_SOURCES}
    ${CONTROLLER_SOURCES}
    # ${AUDIO_SOURCES}
    # ${CORE_SOURCES}
    # ${FFMPEG_SOURCES}
    # ${RENDER_SOURCES}
    # ${UTILS_SOURCES}
    PARENT_SCOPE
)
