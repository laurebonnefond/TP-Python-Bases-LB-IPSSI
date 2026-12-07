import socket

serveur = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

serveur.bind(("127.0.0.1", 6000))

serveur.listen()

print("Serveur en écoute sur 127.0.0.1:6000")
