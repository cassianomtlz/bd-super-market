import mysql.connector

conn = mysql.connector.connect(
    host = "localhost",
    user = "jose",
    password = "123456",
    database = "t_final"
)


cursor = conn.cursor()

cursor.execute("""
INSERT INTO Produto
(Nome, Marca, Categoria, Peso, Valor_Unitario)
VALUES
('Arroz', 'Tio João', 'Alimentos', 5, 29.90)
""")

conn.commit()

print("Produto inserido!")

conn.close()