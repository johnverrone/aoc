package main

import "core:fmt"
import "core:slice"
import "core:strings"

sample := "groovyyoyo"

order := "roygbv"

// input := sample
input := #load("in.txt", string)

main :: proc() {
	input = strings.trim_space(input)
	curr_pos := 0
	distance := 0
	for r in input {
		next_pos := strings.index_rune(order, r)
		jump := next_pos - curr_pos
		if jump <= 0 {
			jump += 6
		}
		distance += jump
		curr_pos = next_pos
	}
	fmt.printfln("%d", distance)

	// part 2
	d2 := 0
	curr_letter: byte = 'r'
	curr_pos2 := strings.index_byte(order, curr_letter)
	next_pos: int
	next_idx := -1
	seen: [dynamic]int
	defer delete(seen)
	for len(seen) < len(input) {
		max := 0
		for i := 0; i < len(input); i += 1 {
			if slice.contains(seen[:], i) do continue
			next_pos = strings.index_byte(order, input[i])
			jump := next_pos - curr_pos2
			if jump <= 0 {
				jump += 6
			}
			if jump > max {
				max = jump
				next_idx = i
			}
		}
		next_letter := input[next_idx]
		append(&seen, next_idx)
		d2 += max
		curr_letter = next_letter
		curr_pos2 = strings.index_byte(order, next_letter)
	}

	fmt.println(d2)
}
