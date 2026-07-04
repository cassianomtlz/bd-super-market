# DELETE SELECT E UPDATE SÃO NECESSARIOS, INSERT TBM PARA FAZER O CRUD NO BANCO DE DADOS

import streamlit as st
import requests 
import pandas as pd 
import plotly.express as px
import mysql.connector 
from database.connection import get_connection

import streamlit as st

st.set_page_config(
    page_title="Sistema de Mercado",
    page_icon="🛒",
    layout="wide"
)

st.title("Sistema de Gestão de Mercado")

st.write("Selecione uma página no menu lateral.")