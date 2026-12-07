def tous_differents(nombres):
    for indice, nombre in enumerate(nombres):
        for autre_nombre in nombres[indice + 1:]:
            if nombre == autre_nombre:
                return False
    return True


print(tous_differents([1, 5, 7, 9]))
print(tous_differents([2, 4, 5, 5, 7, 9]))