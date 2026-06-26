package main

import (
	"bufio"
	"fmt"
	"os"
	"strconv"
)

func readInts() (string, error) {
	file, err := os.Open("input.txt")
	if err != nil {
		return "", err
	}
	defer file.Close()
	var text string
	scanner := bufio.NewScanner(file)
	for scanner.Scan() {
		text = scanner.Text()
	}

	if err := scanner.Err(); err != nil {
		return "", err
	}
	return text, nil
}

func main() {
	// runTestInput()
	ints, err := readInts()
	if err != nil {
		fmt.Println(err)
	}
	var nums = make([]int, len(ints))
	for i, c := range ints {
		nums[i], err = strconv.Atoi(string(c))
		if err != nil {
			panic(err)
		}
	}
	var sums []int
	length := len(nums) - 1
	for j, v := range nums {
		if j == length {
			if v == nums[0] {
				sums = append(sums, v)
			}
			continue
		}
		if v == nums[j+1] {
			sums = append(sums, v)
		}
	}
	fmt.Println(sums)
	var total int
	for _, v := range sums {
		total += v
	}
	fmt.Println("Total: ", total)
}
