import requests
from bcb import sgs
import os
import json


DB_FILE = "selic_db.json"

BCB_HISTORICO_URL = "https://www.bcb.gov.br/api/servico/sitebcb/historicotaxasjuros"

BCB_ULTIMOS2VALORES_URL = "https://www.bcb.gov.br/api/servico/sitebcb/historicotaxasjuros?$top=2&$skip=0"

def carga_inicial():
    response = requests.get(BCB_HISTORICO_URL, timeout=15)
    response.raise_for_status()
    conteudo = response.json().get("conteudo")
    db = {}
    for item in conteudo:
        date_reuniao = item.get("DataReuniaoCopom")
        if date_reuniao:
            chave = date_reuniao.split("T")[0]
            db[chave] = item
    with open(DB_FILE, "w", encoding="utf-8") as f:
        json.dump(db, f, ensure_ascii=False, indent=2)


def carregr_db() -> dict:
    if not os.path.exists(DB_FILE):
        return carga_inicial()
    
    with open(DB_FILE, "r", encoding="utf-8") as f:
        db = json.load(f)

    return db


def atualizar_ultima_selic(db: dict) -> dict:
    serie = sgs.get({"selic": 432}, last=1)

    if serie.empty:
        print("Nenhum dado retornado.")
        return db

    ultima_data = serie.index[-1].strftime("%Y-%m-%d")
    ultima_taxa = float(serie["selic"].iloc[-1])

    if ultima_data not in db:
        db[ultima_data] = {
            "DataReuniaoCopom": ultima_data,
            "MetaSelic": ultima_taxa,
        }
        with open(DB_FILE, "w", encoding="utf-8") as f:
            json.dump(db, f, ensure_ascii=False, indent=2)
        print(f"Nova reunião adicionada: {ultima_data} → {ultima_taxa}%")
    else:
        print(f"Reunião {ultima_data} já existe no banco. Nada atualizado.")

    return db

def ultimo_registro(db: dict):
    ultima_chave = sorted(db.keys())[-1]
    return ultima_chave, db[ultima_chave]


if __name__ == "__main__":
    db =carregr_db()

    db = atualizar_ultima_selic(db)

