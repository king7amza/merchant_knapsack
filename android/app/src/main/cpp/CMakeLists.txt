cmake_minimum_required(VERSION 3.10)
project(knapsack)

add_library(
    knapsack
    SHARED
    knapsack.cpp
)

# ✅ اجبار إعادة البناء
set_target_properties(knapsack PROPERTIES
    LINK_FLAGS "-Wl,--no-as-needed"
)

find_library(
    log-lib
    log
)

target_link_libraries(
    knapsack
    ${log-lib}
)