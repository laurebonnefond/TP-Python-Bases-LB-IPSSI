import threading
import socket

serveur = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
serveur.bind(("127.0.0.1", 6000))
serveur.listen()

print("Serveur en écoute sur 127.0.0.1:6000")

def gerer_client(connexion, adresse_client):
    print("Client connecté :", adresse_client)

nombre_clients = 0

while True:
    connexion, adresse_client = serveur.accept()

    nombre_clients += 1
    print("Nombre de clients connectés :", nombre_clients)

    threading.Thread(
        target=gerer_client,
        args=(connexion, adresse_client)
    ).start()
   