from database.connection import get_connection


def inserir_produto(nome, marca, categoria, valor, peso, id_estoque=None):
    conn = get_connection()
    cursor = conn.cursor()

    sql = """
    INSERT INTO Produto
    (
        Nome,
        Marca,
        Categoria,
        Valor_Unitario,
        Peso,
        fk_Estoque_ID_Estoque
    )
    VALUES
    (%s,%s,%s,%s,%s,%s)
    """

    cursor.execute(
        sql,
        (
            nome,
            marca,
            categoria,
            valor,
            peso,
            id_estoque
        )
    )

    conn.commit()

    cursor.close()
    conn.close()


def atualizar_produto(id_produto, nome, marca, categoria, valor, peso, id_estoque):

    conn = get_connection()
    cursor = conn.cursor()

    sql = """
    UPDATE Produto
    SET
        Nome = %s,
        Marca = %s,
        Categoria = %s,
        Valor_Unitario = %s,
        Peso = %s,
        fk_Estoque_ID_Estoque = %s
    WHERE ID_Produto = %s
    """

    cursor.execute(
        sql,
        (
            nome,
            marca,
            categoria,
            valor,
            peso,
            id_estoque,
            id_produto
        )
    )

    conn.commit()

    cursor.close()
    conn.close()


def excluir_produto(id_produto):

    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute(
        """
        DELETE FROM Produto
        WHERE ID_Produto = %s
        """,
        (id_produto,)
    )

    conn.commit()

    cursor.close()
    conn.close()