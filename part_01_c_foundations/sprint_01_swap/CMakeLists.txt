add_library(sprint_01_swap swap.c)
target_include_directories(sprint_01_swap PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}")
target_link_libraries(sprint_01_swap PRIVATE book_options)

if(BUILD_TESTING)
    add_executable(test_swap test_swap.c)
    target_link_libraries(test_swap PRIVATE sprint_01_swap book_options)
    add_test(NAME c_swap COMMAND test_swap)

    add_executable(test_interop test_interop.cpp)
    target_link_libraries(test_interop PRIVATE sprint_01_swap book_options)
    add_test(NAME cpp_c_interop COMMAND test_interop)
endif()
