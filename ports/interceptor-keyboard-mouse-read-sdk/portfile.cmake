vcpkg_download_distfile(SDK_ARCHIVE
    URLS "https://raw.githubusercontent.com/TitanCSA/sdk-packages/8457d9b2c99ac3b204a922b98c2a9ef169fad8e9/release-assets/Interceptor-Keyboard-Mouse-READ/sdk-v1.0.11.26/interceptor-keyboard-mouse-read-sdk-1.0.11.26.tar.gz"
    FILENAME "interceptor-keyboard-mouse-read-sdk-1.0.11.26.tar.gz"
    SHA512 b3bd765af0cdbdb8cd801203256bf1865a707751e031ae49821002aca454b62633909967f476c5f688178560586f46a9959bdfad2d23f2773ed45a95c4918f40
)
vcpkg_extract_source_archive(SOURCE_PATH ARCHIVE "${SDK_ARCHIVE}" NO_REMOVE_ONE_LEVEL)
vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}")
vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME InterceptorRead CONFIG_PATH lib/cmake/InterceptorRead)
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include" "${CURRENT_PACKAGES_DIR}/debug/share")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
