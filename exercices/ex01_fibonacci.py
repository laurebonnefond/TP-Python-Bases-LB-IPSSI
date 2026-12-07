a = 0
b = 1
print(a)
print(b)

c = a + b
print(c)

a = b
b = c

c = a + b
print(c)

while c < 50:
    print(c)
    a = b
    b = c
    c = a + b

#methode finale :
a = 0
b = 1

print(a)
print(b)

while True:
    c = a + b

    if c >= 50:
        break

    print(c)

    a = b
    b = c