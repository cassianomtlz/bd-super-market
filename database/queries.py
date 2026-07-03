import pandas as pd
from database.connection import get_connection
def get_produtos():
    conn = get_connection()

    df = pd.read_sql("""
                     select * from Produto
                     """, conn)
    
    return df

def get_clientes():
    conn = get_connection()

    df = pd.read_sql("""
                     select * from Clientes
                     """, conn)
    
    return df

def get_Fornecedores():
    conn = get_connection()

    df = pd.read_sql("""
                     select * from Fornecedores
                     """, conn)
    
    return df