add_library(book_options INTERFACE)

if(CMAKE_C_COMPILER_ID MATCHES "GNU|Clang" AND CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
    target_compile_options(book_options INTERFACE
        $<$<COMPILE_LANGUAGE:C,CXX>:-Wall;-Wextra;-Wpedantic>)
    if(BOOK_ENABLE_SANITIZERS)
        target_compile_options(book_options INTERFACE
            $<$<COMPILE_LANGUAGE:C,CXX>:-fsanitize=address,undefined;-fno-omit-frame-pointer>)
        target_link_options(book_options INTERFACE -fsanitize=address,undefined)
    endif()
elseif(BOOK_ENABLE_SANITIZERS)
    message(FATAL_ERROR "Sanitizers require GCC or Clang")
endif()
