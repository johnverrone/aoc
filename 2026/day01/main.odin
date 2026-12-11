package main

import "core:fmt"
import "core:slice"
import "core:strconv"
import "core:strings"

input := #load("in.txt", string)

m: map[int]int

main :: proc() {
	nums := strings.split_lines(strings.trim_space(input))

	m = make(map[int]int)
	defer delete(m)

	for num in nums {
		n := strconv.parse_int(num) or_else panic("bad input")
		curr := m[n]
		m[n] = curr + 1
	}

	keys := make([dynamic]int, 0, len(m))
	defer delete(keys)
	for k in m {
		append(&keys, k)
	}

	slice.sort_by(keys[:], proc(a, b: int) -> bool {return m[a] < m[b]})

	len := len(keys)
	fmt.println(keys[len - 1] * keys[len - 2] * keys[len - 3])
	fmt.println(keys[0] * keys[1] * keys[2])
}
