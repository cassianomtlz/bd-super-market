# DELETE SELECT E UPDATE SÃO NECESSARIOS, INSERT TBM PARA FAZER O CRUD NO BANCO DE DADOS

import streamlit as st
import requests 
import pandas as pd 
import plotly.express as px
import mysql.connector 
from database.connection import get_connection

st.set_page_config(layout= 'wide')
def get_connection():
    return mysql.connector.connect(
        host="localhost",
        user="jose",
        password="123456",
        database="t_final"
    )


conn = get_connection()

df_produtos = pd.read_sql("""
                          select * from Produto
                          """, conn)

conn.close()

df = pd.read_sql("""
SELECT Categoria,
COUNT(*) Total
FROM Produto
GROUP BY Categoria
""", conn)

fig = px.pie(
    df,
    values="Total",
    names="Categoria",
    hole=0.55
)

st.plotly_chart(fig, use_container_width=True)