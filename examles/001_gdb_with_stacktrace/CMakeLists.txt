cmake_minimum_required(VERSION 3.10)
project(StackDemo C)

# Компиляция без оптимизаций и с отладочной информацией
set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -g -O0 -fno-omit-frame-pointer")

add_executable(stack_demo src/main.c)
