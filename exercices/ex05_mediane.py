a = int(input("Premier nombre : "))
b = int(input("Deuxième nombre : "))
c = int(input("Troisième nombre : "))

if (a >= b and a <= c) or (a <= b and a >= c):
    mediane = a

elif (b >= a and b <= c) or (b <= a and b >= c):
    mediane = b

else:
    mediane = c

print("Médiane :", mediane)