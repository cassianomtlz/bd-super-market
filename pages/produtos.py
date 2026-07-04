import streamlit as st
from database.queries import get_produtos
from database.queries import get_produto_por_id
from database.crud import inserir_produto
from database.crud import atualizar_produto
from database.crud import excluir_produto



st.title("Produtos")

df = get_produtos()


tab1, tab2, tab3, tab4 = st.tabs(
    [
        "📋 Lista",
        "➕ Cadastrar",
        "✏️ Editar",
        "🗑️ Excluir"
    ]
)

with tab1:

    st.subheader("Produtos cadastrados")
    df = get_produtos()
    st.dataframe(df, use_container_width=True, hide_index=True)


with tab2:

    st.subheader("Cadastrar novo produto")

    with st.form("cadastro_produto"):

        nome = st.text_input("Nome")

        marca = st.text_input("Marca")

        categoria = st.text_input("Categoria")

        valor = st.number_input(
            "Valor Unitário",
            min_value=0.0,
            step=0.50
        )

        peso = st.number_input(
            "Peso (kg)",
            min_value=0.0,
            step=0.10
        )

        estoque = st.number_input(
            "ID do Estoque",
            min_value=1,
            step=1
        )

        cadastrar = st.form_submit_button(
            "Cadastrar Produto"
        )

    if cadastrar:

        try:

            inserir_produto(
                nome,
                marca,
                categoria,
                valor,
                peso,
                estoque
            )

            st.success("Produto cadastrado com sucesso!")

            st.rerun()

        except Exception as erro:

            st.error(erro)


with tab3:

    st.subheader("Editar Produto")

    df = get_produtos()

    produto = st.selectbox(
        "Selecione um produto",
        df["ID_Produto"]
    )

    dados = get_produto_por_id(produto)

    if not dados.empty:

        linha = dados.iloc[0]

        with st.form("editar_produto"):

            nome = st.text_input(
                "Nome",
                value=linha["Nome"]
            )

            marca = st.text_input(
                "Marca",
                value=linha["Marca"]
            )

            categoria = st.text_input(
                "Categoria",
                value=linha["Categoria"]
            )

            valor = st.number_input(
                "Valor",
                value=float(linha["Valor_Unitario"])
            )

            peso = st.number_input(
                "Peso",
                value=float(linha["Peso"])
            )

            estoque = st.number_input(
                "ID Estoque",
                value=int(linha["fk_Estoque_ID_Estoque"])
            )

            salvar = st.form_submit_button(
                "Salvar Alterações"
            )

        if salvar:

            atualizar_produto(
                produto,
                nome,
                marca,
                categoria,
                valor,
                peso,
                estoque
            )

            st.success("Produto atualizado!")

            st.rerun()



with tab4:

    st.subheader("Excluir Produto")

    df = get_produtos()

    produto = st.selectbox(
        "Produto",
        df["ID_Produto"],
        key="excluir"
    )

    dados = get_produto_por_id(produto)

    if not dados.empty:

        st.write(dados)

        if st.button("Excluir Produto"):

            excluir_produto(produto)

            st.success("Produto removido!")

            st.rerun()