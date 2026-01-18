package main

import "core:fmt"

Color :: enum {
    red,
    green,
    blue,
}

Vector3 :: struct {
    x: f32,
    y: f32,
    z: f32,
}

Player :: struct {
    name: string,
    position: Vector3,
    health: f32,
}

Direction :: enum {
    north,
    south,
    east,
    west,
}

PI :: 3.14159
MAX_PLAYERS :: 100

add :: proc(a: f32, b: f32) -> f32 {
    return a + b
}

multiply :: proc(a: f32, b: f32) -> f32 {
    return a * b
}

get_player_position :: proc(player: ^Player) -> Vector3 {
    return player.position
}

main :: proc() {
    fmt.println("Hello from Odin!")

    player := Player{
        name = "Hero",
        position = Vector3{x = 1.0, y = 2.0, z = 3.0},
        health = 100.0,
    }

    fmt.println("Player:", player.name)
    fmt.println("Position:", get_player_position(&player))

    result := add(10.0, 20.0)
    fmt.println("add(10, 20) =", result)

    color := Color.red
    fmt.println("Color:", color)
}
