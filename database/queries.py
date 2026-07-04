from database.connection import get_connection
import pandas as pd


# pra retornar um itneiro
def total_produtos():

    conn = get_connection()

    cursor = conn.cursor()

    cursor.execute("SELECT COUNT(*) FROM Produto")

    total = cursor.fetchone()[0]

    cursor.close()
    conn.close()

    return total

# pra retornar um dataframe
def get_produtos():

    conn = get_connection()

    sql = """
    SELECT
        ID_Produto,
        Nome,
        Marca,
        Categoria,
        Valor_Unitario,
        Peso
    FROM Produto
    ORDER BY ID_Produto
    """

    df = pd.read_sql(sql, conn)

    conn.close()

    return df

def get_produto_por_id(id_produto):

    conn = get_connection()

    df = pd.read_sql(
        """
        SELECT *
        FROM Produto
        WHERE ID_Produto = %s
        """,
        conn,
        params=(id_produto,)
    )

    conn.close()

    return df