import socket
import threading
import sqlite3
from datetime import datetime

HOST = "127.0.0.1"
PORT = 6000

verrou = threading.Lock()
clients = {}
conversation = []

# Initialisation de la base SQLite
def initialiser_base():
    with sqlite3.connect("py_chat/chat.db") as db:
        db.execute("""
            CREATE TABLE IF NOT EXISTS conversation (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                ligne TEXT NOT NULL
            )
        """)
        lignes = db.execute(
            "SELECT ligne FROM conversation ORDER BY id"
        ).fetchall()
    conversation.extend(ligne[0] for ligne in lignes)


def ajouter_conversation(ligne):
    with verrou:
        conversation.append(ligne)

    print(ligne)

    with sqlite3.connect("py_chat/chat.db") as db:
        db.execute(
            "INSERT INTO conversation (ligne) VALUES (?)",
            (ligne,)
        )


def envoyer(connexion, texte):
    connexion.sendall((texte + "\n").encode("utf-8"))


def gerer_client(connexion, adresse):
    pseudo = None
    fichier = connexion.makefile("r", encoding="utf-8")

    try:
        # Demander un pseudo valide et unique
        while True:
            envoyer(connexion, "Choisissez un pseudo >")
            pseudo = fichier.readline().strip()

            with verrou:
                if not pseudo:
                    valide = False
                elif pseudo in clients:
                    valide = False
                else:
                    clients[pseudo] = connexion
                    valide = True

            if valide:
                break

            envoyer(connexion, "Pseudo invalide.")
            

        print("Client connecté :", pseudo)
        ajouter_conversation(f"*** {pseudo} s'est connecté(e)")
        envoyer(connexion, f"Bienvenue {pseudo} !")

        while True:
            envoyer(
                connexion,
                "1 : écrire un message    2 : voir la conversation    "
                "3 : pseudos connectés    0 : quitter >"
            )

            choix = fichier.readline()
            if not choix:
                break
            choix = choix.strip()

            if choix == "1":
                envoyer(connexion, "Votre message >")
                message = fichier.readline()

                if not message:
                    break

                message = message.strip()

                if message:
                    heure = datetime.now().strftime("%H:%M")
                    ligne = f"[{heure}] {pseudo} : {message}"
                    ajouter_conversation(ligne)
                    envoyer(connexion, "Message envoyé.")
                else:
                    envoyer(connexion, "Message vide.")

            elif choix == "2":
                envoyer(connexion, "--- conversation ---")

                with verrou:
                    historique = list(conversation)

                if historique:
                    for ligne in historique:
                        envoyer(connexion, ligne)
                else:
                    envoyer(connexion, "(vide)")

                envoyer(connexion, "--- fin ---")

            elif choix == "3":
                with verrou:
                    pseudos = list(clients.keys())

                envoyer(connexion, "Pseudos connectés :")
                envoyer(connexion, ", ".join(pseudos) if pseudos else "(vide)")

            elif choix == "0":
                envoyer(connexion, "Déconnexion demandée.")
                break

            else:
                envoyer(connexion, "Choix invalide.")

    except (ConnectionError, OSError):
        print("Connexion interrompue :", pseudo)

    finally:
        if pseudo is not None:
            with verrou:
                clients.pop(pseudo, None)

            ajouter_conversation(f"*** {pseudo} s'est déconnecté(e)")
            print("Client déconnecté :", pseudo)

        fichier.close()
        connexion.close()


# Démarrage du serveur
initialiser_base()

serveur = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
serveur.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
serveur.bind((HOST, PORT))
serveur.listen()

print(f"Serveur en écoute sur {HOST}:{PORT}")

while True:
    connexion, adresse = serveur.accept()

    threading.Thread(
        target=gerer_client,
        args=(connexion, adresse),
        daemon=True
    ).start()