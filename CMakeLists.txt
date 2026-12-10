cmake_minimum_required(VERSION 3.16)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
project(ml_drill LANGUAGES CXX)

add_library(ml INTERFACE)
target_include_directories(ml INTERFACE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_compile_features(ml INTERFACE cxx_std_26)
set(CMAKE_CXX_EXTENSIONS OFF)


add_custom_target(interfaces ALL)
foreach(id IN ITEMS 01 02 03 04 05 06 07 08 09 10 11 12)
    set(source tests/lesson${id}.cpp)
    add_library(interface${id} OBJECT EXCLUDE_FROM_ALL ${source})
    target_link_libraries(interface${id} PRIVATE ml)
    add_dependencies(interfaces interface${id})

    add_library(lesson${id} OBJECT EXCLUDE_FROM_ALL ${source})
    target_link_libraries(lesson${id} PRIVATE ml)
    target_compile_definitions(lesson${id} PRIVATE ML_CHECK_BEHAVIOR)
endforeach()

add_executable(power_estimate EXCLUDE_FROM_ALL app/main.cpp)
target_link_libraries(power_estimate PRIVATE ml)
