if(BUILD_TESTING)
    # Chapters may use Catch2 when installed; the introductory tests need no dependencies.
    find_package(Catch2 3 QUIET)
    if(Catch2_FOUND)
        include(Catch)
    endif()
endif()
