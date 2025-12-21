import yaml
import json
import random
import json
import random

def nettoyer_json_embedded(data, max_depth=5):
    """Essaie de décoder un JSON encodé plusieurs fois."""
    for _ in range(max_depth):
        if isinstance(data, list):
            return data
        try:
            data = json.loads(data)
        except (json.JSONDecodeError, TypeError):
            break
    return data if isinstance(data, list) else []



def generer_yaml_depuis_formulaire(params):
    (
        theme, nom, musique, lumiere, duree_phase
    ) = params


    seance = {
        "metadata": {
            "name": nom,
            "description": f"Seance '{theme}' avec musique, lumières et encouragements"
        },
        "automations": {
            "starters": [
                {
                    "type": "assistant.event.OkGoogle",
                    "eventData": "query",
                    "is": f"demarrer seance {theme}"
                }
            ],
            "actions": []
        }
    }
    myradios=["RCI Guadeloupe","Bel Radio Guadeloupe","chantezouk guadeloupe 971","Guadeloupe La 1ere","Fun Radio Guadeloupe","RFM GUADELOUPE","Cherie FM Guadeloupe","Blue Melody School Radio","Radio Vie Meilleure","Zouk Radio","RCI MARTINIQUE","Bel Radio Martinique","Martinique la 1ère","Radio Actif Martinique","Identité Radio Martinique","MIXX FM MARTINIQUE","Cherie FM Martinique","TRACE FM Martinique","RBR","Radio Saint-Louis","Radio Péyi Guyane","Guyane la 1ère","RFM GUYANE","KFM Guyane","Ouest FM Guyane","Radio Classica Guyane","Vibes Radio Caraibes","HERA RADIO","KANW","WGN Radio","ANTENNE REUNION RADIO","Fun Radio Reunion","RADIO STAR REUNION","Réunion La 1ère","reunion Radio","URBAN HIT REUNION","Frequence sud Reunion","NRJ REUNION","CHERIE FM REUNION","RIRE \u0026 CHANSONS REUNION","Mayotte FM","Mayotte la 1ère","Radio dziani Voix du Lac","Saint-Pierre-et-Miquelon la 1ère","Radio Archipel Fm","RADIO STAR REUNION","sensuelleradio","CILE-FM","Dago Radio Sound","Made in 80","PLAY ZOUK ANTILLES","Réunion La 1ère","Radio Freedom FM","Polynésie la 1ère","Radio PLONSK","High Plains Public Radio","Nouvelle-Calédonie la 1ère","RADIO BONNE NOUVELLE","Hits 1 Côte Basque","Atlantica Oldies","Sunny Days Station","LA16.fr","Atlantica","Corail Radio","Atlantica Soleil","Radio Moliets","Wallis-et-Futuna la 1ère","Radio Sempione","Made in 80","RJB","Yellowstone Public Radio","Crucial Velocity Radio","Radio G!","Radio Prédication","Radio Felicidad","frequence-tropicale"]

    seance["automations"]["actions"].extend([
        {
            "type": "assistant.command.Broadcast",
            "message": f"Bienvenue dans ta radio {nom}",
            "devices": "Jardin de devant - Jardin de devant"
        },
        {
            "type": "time.delay",
            "for": f"10sec"
        },
        {
            "type": "assistant.command.OkGoogle",
            "okGoogle": f"joue {musique}",
            "devices": "Jardin de devant - Jardin de devant"
        },
        {
            "type": "time.delay",
            "for": f"5sec"
        },
        {
            "type": "device.command.ActivateScene",
            "activate": "true",
            "devices": f"en mode {lumiere}"
        }
    ])

    for radio in myradios: 

        seance["automations"]["actions"].extend([
            {
                "type": "time.delay",
                "for": f"5sec"
            },
            {
                "type": "assistant.command.Broadcast",
                "message": f"vous aller maintenant ecouter {radio}",
                "devices": "Jardin de devant - Jardin de devant"
            },
            {
                "type": "assistant.command.OkGoogle",
                "okGoogle": f"joue {radio} sur tune in",
                "devices": "Jardin de devant - Jardin de devant"
            },
            {
                "type": "time.delay",
                "for": f"{duree_phase}sec"
            },


            {
                "type": "device.command.ActivateScene",
                "activate": "true",
                "devices": "en mode flash"
            }
        ])

    seance["automations"]["actions"].extend([
        {
            "type": "assistant.command.OkGoogle",
            "okGoogle": "repete apres moi Seance terminee bravo",
            "devices": "Jardin de devant - Jardin de devant"
        },
        {
            "type": "assistant.command.OkGoogle",
            "okGoogle": "arrete la musique",
            "devices": "Jardin de devant - Jardin de devant"
        },
        {
            "type": "assistant.command.OkGoogle",
            "okGoogle": "eteins la lampe",
            "devices": "Jardin de devant - Jardin de devant"
        }
    ])

    nom_fichier = f"seance_{theme}.yaml"
    with open(nom_fichier, "w", encoding="utf-8") as fichier:
        yaml.dump(seance, fichier, sort_keys=False)

    print(f"✅ Fichier YAML '{nom_fichier}' généré avec succès.")

    return nom_fichier  # ← retourne le nom du fichier


theme="toutes radio de outre mer"
nom="mes radio d'outre mer"
musique = "ouest fm guyane"
lumiere="bleu doux"

duree_phase="40"
generer_yaml_depuis_formulaire((theme, nom, musique, lumiere, duree_phase))

