with open("test.txt", "r") as f:
    d = f.readlines()


# x = [(len(literal_eval(v.replace("\n", ""))), len(v.replace("\n", ""))) for v in d]
x = [(len(r"{}".format(v.rstrip())), v) for v in d]


print(x)
# with open("test.txt", "rb") as f:
#     d = f.readlines()
#
# c = [(len(repr(b)) - 1) - len(b) for b in d]
# y = [(len(repr(b)), len(b)) for b in d]
#
# print(sum(c))
# print(d)
# print(y)
