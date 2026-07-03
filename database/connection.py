import mysql.connector
import streamlit as st

def get_connection():
    return mysql.connector.connect(
        host="localhost",
        user="jose",
        password="123456",
        database="t_final"
    )