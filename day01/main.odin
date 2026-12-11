package main

import "core:fmt"
import "core:slice"
import "core:strconv"
import "core:strings"

sample := `
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
`

input := #load("in.txt", string)

Key :: struct {
	n:     int,
	count: int,
}

m: map[int]int

main :: proc() {
	nums := strings.split_lines(strings.trim_space(input))

	m = make(map[int]int)
	defer delete(m)
	top := [3]Key{{}, {}, {}}

	for num in nums {
		n := strconv.parse_int(num) or_else panic("bad input")
		curr := m[n]
		m[n] = curr + 1
		if m[n] > top[0].count {
			top[0] = Key{n, m[n]}
		} else if m[n] > top[1].count {
			top[1] = Key{n, m[n]}
		} else if m[n] > top[2].count {
			top[2] = Key{n, m[n]}
		}
	}

	keys := make([dynamic]int, 0, len(m))
	defer delete(keys)
	for k in m {
		append(&keys, k)
	}

	slice.sort_by(keys[:], proc(a, b: int) -> bool {return m[a] < m[b]})

	fmt.println(top[0].n * top[1].n * top[2].n)
	fmt.println(keys[0] * keys[1] * keys[2])
}
