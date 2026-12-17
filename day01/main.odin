package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

NUMS : [4096]int

part1 :: proc() {
	max : [3][2]int
	for n, i in NUMS {
		if n > max[0][0] {
			max[0] = { n, i }
			if n > max[1][0] {
				max[0] = max[1]
				max[1] = { n, i }
			}
			if n > max[2][0] {
				max[1] = max[2]
				max[2] = { n, i }
			}
		}
	}
	fmt.println(max[0][1]*max[1][1]*max[2][1])
}

part2 :: proc() {
	min : [3][2]int = { 99999, 99999, 99999 }
	for n, i in NUMS {
		if n == 0 {
			continue;
		}
		if n < min[0][0] {
			min[0] = { n, i }
			if n < min[1][0] {
				min[0] = min[1]
				min[1] = { n, i }
			}
			if n < min[2][0] {
				min[1] = min[2]
				min[2] = { n, i }
			}
		}
	}
	fmt.println(min[0][1]*min[1][1]*min[2][1])
}

main :: proc() {
	FILE_NAME :: "./input.txt"
	input, err := os.read_entire_file_from_path(FILE_NAME, context.allocator)
	assert(err == nil, "Could not read '"+FILE_NAME+"'")
	defer delete(input)
	lines := string(input)
	for l in strings.split_lines_iterator(&lines) {
		num, _ := strconv.parse_int(l)
		NUMS[num] += 1
	}
	part1()
	part2()
}
