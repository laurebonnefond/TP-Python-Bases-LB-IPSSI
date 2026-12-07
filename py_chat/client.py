import socket
import threading

client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

client.connect(("127.0.0.1", 6000))

while True:
    message = input("Vous : ")

    if message == "quit":
        break

    client.sendall(message.encode("utf-8"))

    reponse = client.recv(1024)
    print("Serveur :", reponse.decode("utf-8"))

client.close()
print("Connexion fermée.")