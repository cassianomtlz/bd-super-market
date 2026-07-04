import streamlit as st

from database.queries import total_produtos

st.title("Dashboard")

st.metric(
    label="Produtos cadastrados",
    value=total_produtos()
)

