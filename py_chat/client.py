import socket

client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
client.connect(("127.0.0.1", 6000))

fichier = client.makefile("r", encoding="utf-8")


def recevoir_jusqua_invite():
    while True:
        ligne = fichier.readline()

        if not ligne:
            return False

        ligne = ligne.rstrip("\n")
        print("Serveur :", ligne)

        if ligne.endswith(">"):
            return True


try:
    while recevoir_jusqua_invite():
        reponse = input("Vous : ")
        client.sendall((reponse + "\n").encode("utf-8"))

except (ConnectionError, OSError):
    print("Connexion interrompue.")

finally:
    fichier.close()
    client.close()
    print("Connexion fermée.")