temperature = input("Température à convertir (ex. 45F, 102C) : ")

unite = temperature[-1]
valeur = float(temperature[:-1])

if unite == "F":
    resultat = (valeur - 32) * 5 / 9
    print("La température en Celsius est de", resultat, "degrés.")

else:
    resultat = valeur * 9 / 5 + 32
    print("La température en Fahrenheit est de", resultat, "degrés.") 
