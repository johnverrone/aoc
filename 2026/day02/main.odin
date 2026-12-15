package main

import "core:fmt"
import "core:slice"
import "core:strings"
import "core:unicode/utf8"

sample := "vrvbvg"

order := "roygbv"

input := sample
// input := #load("in.txt", string)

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
	// map the bytes into a count
	d2 := 0
	curr_color_idx := 0
	inst_count := make(map[rune]int)
	for c in input {
		inst_count[c] += 1
	}

	// find colors that exist in the program
	present_b := strings.builder_make()
	defer strings.builder_destroy(&present_b)
	strings.write_rune(&present_b, 'r')
	for k, v in inst_count {
		if v > 0 && k != 'r' {
			strings.write_rune(&present_b, k)
		}
	}

	present := utf8.string_to_runes(strings.to_string(present_b), context.temp_allocator)
	for c in present {
		oi := strings.index_rune(order, c)

		fmt.println(c, oi)
		fmt.println(c)
	}
	slice.sort_by(present, proc(a, b: rune) -> bool {
		idx_a := strings.index_rune(order, a)
		idx_b := strings.index_rune(order, b)
		return idx_b < idx_a
	})
	fmt.printfln("present colors: %s", present)

	fmt.println(d2)
}
