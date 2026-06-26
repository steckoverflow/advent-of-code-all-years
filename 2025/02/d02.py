# example = "11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124"

with open("./2025/02/d02.txt") as f:
    data = f.read().strip()


dups = []
ranges = [list(map(int, r.split("-"))) for r in data.split(",")]

for s, e in ranges:
    for i in range(s, e + 1):
        si = str(i)
        if si[0 : len(si) // 2] == si[len(si) // 2 :]:
            dups.append(i)

print(sum(dups))
