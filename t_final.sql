
/* TFinal_Logico */

CREATE TABLE Lote (
    ID_Lote INT not null auto_increment PRIMARY KEY,
    Tamanho DECIMAL(10,2),
    Mercadoria VARCHAR(100),
    Quantidade INTEGER,
    Peso DECIMAL(10,2),
    Data_de_Validade DATE
);

CREATE TABLE Produto (
    ID_Produto INT not null auto_increment PRIMARY KEY,
    Valor_Unitario DECIMAL(10,2),
    Categoria VARCHAR(100),
    Peso DECIMAL(10,2),
    Nome VARCHAR(100),
    Marca VARCHAR(100),
    fk_Estoque_ID_Estoque INTEGER
);

CREATE TABLE Nota (
    ID_Nota INT not null auto_increment PRIMARY KEY,
    Nota_Fiscal INTEGER,
    fk_Cliente_ID_Cliente INTEGER,
    fk_Caixa_ID_Caixa INTEGER
);

CREATE TABLE Fornecedor (
    ID_Fornecedor INT not null auto_increment PRIMARY KEY,
    Nome VARCHAR(100),
    Contrato VARCHAR(100),
    Vendas INTEGER,
    Categoria VARCHAR(100),
    CNPJ_CPF CHAR(14)
);

CREATE TABLE Setor (
    ID_Setor INT not null auto_increment PRIMARY KEY,
    Nome VARCHAR(100)
);

CREATE TABLE Caixa (
    ID_Caixa INT not null auto_increment PRIMARY KEY,
    Saldo DECIMAL(10,2),
    Venda INTEGER,
    Produto VARCHAR(100)
);

CREATE TABLE Funcionario (
    ID_Funcionario INT not null auto_increment PRIMARY KEY,
    Nome VARCHAR(100),
    CPF CHAR(11),
    Telefone BIGINT,
    Cargo VARCHAR(100)
);

CREATE TABLE Estoque (
    ID_Estoque INT not null auto_increment PRIMARY KEY,
    Venda INTEGER,
    Espaco_Disponivel INTEGER
);

CREATE TABLE Cliente (
    ID_Cliente INT not null auto_increment PRIMARY KEY,
    Nome VARCHAR(100),
    Telefone BIGINT,
    CPF CHAR(11),
    Nota_Fiscal INTEGER
);

CREATE TABLE Venda_do_Lote (
    ID_VendadoLote INT not null auto_increment PRIMARY KEY,
    Registro_de_Venda INTEGER
);

CREATE TABLE Beneficiario (
    ID_Beneficiario INT not null auto_increment PRIMARY KEY,
    Nome VARCHAR(100),
    CNPJ_CPF CHAR(14),
    Tipo VARCHAR(100),
    Telefone BIGINT,
    Email VARCHAR(100)
);

CREATE TABLE Fornece_Mercadorias (
    fk_Fornecedor_ID_Fornecedor INTEGER,
    fk_Lote_ID_Lote INTEGER
);

CREATE TABLE E_Guardado (
    fk_Produto_ID_Produto INTEGER,
    fk_Lote_ID_Lote INTEGER
);

CREATE TABLE Organiza_Nota_Produto_Venda_do_Lote (
    fk_Nota_ID_Nota INTEGER,
    fk_Produto_ID_Produto INTEGER,
    fk_Venda_do_Lote_ID_VendadoLote INTEGER
);

CREATE TABLE Interconecta_Produto_Setor_Funcionario_Beneficiario (
    fk_Produto_ID_Produto INTEGER,
    fk_Setor_ID_Setor INTEGER,
    fk_Funcionario_ID_Funcionario INTEGER,
    fk_Beneficiario_ID_Beneficiario INTEGER
);

CREATE TABLE Trabalha (
    fk_Funcionario_ID_Funcionario INTEGER,
    fk_Setor_ID_Setor INTEGER
);

CREATE TABLE Nota_Funcionario (
    fk_Nota_ID_Nota INTEGER,
    fk_Funcionario_ID_Funcionario INTEGER
);
 
ALTER TABLE Produto ADD CONSTRAINT FK_Produto_2
    FOREIGN KEY (fk_Estoque_ID_Estoque)
    REFERENCES Estoque (ID_Estoque)
    ON DELETE RESTRICT;
 
ALTER TABLE Nota ADD CONSTRAINT FK_Nota_2
    FOREIGN KEY (fk_Cliente_ID_Cliente)
    REFERENCES Cliente (ID_Cliente)
    ON DELETE RESTRICT;
 
ALTER TABLE Nota ADD CONSTRAINT FK_Nota_3
    FOREIGN KEY (fk_Caixa_ID_Caixa)
    REFERENCES Caixa (ID_Caixa)
    ON DELETE RESTRICT;
 
ALTER TABLE Fornece_Mercadorias ADD CONSTRAINT FK_Fornece_Mercadorias_1
    FOREIGN KEY (fk_Fornecedor_ID_Fornecedor)
    REFERENCES Fornecedor (ID_Fornecedor)
    ON DELETE RESTRICT;
 
ALTER TABLE Fornece_Mercadorias ADD CONSTRAINT FK_Fornece_Mercadorias_2
    FOREIGN KEY (fk_Lote_ID_Lote)
    REFERENCES Lote (ID_Lote)
    ON DELETE RESTRICT;
 
ALTER TABLE E_Guardado ADD CONSTRAINT FK_E_Guardado_1
    FOREIGN KEY (fk_Produto_ID_Produto)
    REFERENCES Produto (ID_Produto)
    ON DELETE RESTRICT;
 
ALTER TABLE E_Guardado ADD CONSTRAINT FK_E_Guardado_2
    FOREIGN KEY (fk_Lote_ID_Lote)
    REFERENCES Lote (ID_Lote)
    ON DELETE RESTRICT;
 
ALTER TABLE Organiza_Nota_Produto_Venda_do_Lote ADD CONSTRAINT FK_Organiza_Nota_Produto_Venda_do_Lote_1
    FOREIGN KEY (fk_Nota_ID_Nota)
    REFERENCES Nota (ID_Nota)
    ON DELETE NO ACTION;
 
ALTER TABLE Organiza_Nota_Produto_Venda_do_Lote ADD CONSTRAINT FK_Organiza_Nota_Produto_Venda_do_Lote_2
    FOREIGN KEY (fk_Produto_ID_Produto)
    REFERENCES Produto (ID_Produto)
    ON DELETE NO ACTION;
 
ALTER TABLE Organiza_Nota_Produto_Venda_do_Lote ADD CONSTRAINT FK_Organiza_Nota_Produto_Venda_do_Lote_3
    FOREIGN KEY (fk_Venda_do_Lote_ID_VendadoLote)
    REFERENCES Venda_do_Lote (ID_VendadoLote)
    ON DELETE RESTRICT;
 
ALTER TABLE Interconecta_Produto_Setor_Funcionario_Beneficiario ADD CONSTRAINT FK_Interconecta_Produto_Setor_Funcionario_Beneficiario_1
    FOREIGN KEY (fk_Produto_ID_Produto)
    REFERENCES Produto (ID_Produto)
    ON DELETE NO ACTION;
 
ALTER TABLE Interconecta_Produto_Setor_Funcionario_Beneficiario ADD CONSTRAINT FK_Interconecta_Produto_Setor_Funcionario_Beneficiario_2
    FOREIGN KEY (fk_Setor_ID_Setor)
    REFERENCES Setor (ID_Setor)
    ON DELETE RESTRICT;
 
ALTER TABLE Interconecta_Produto_Setor_Funcionario_Beneficiario ADD CONSTRAINT FK_Interconecta_Produto_Setor_Funcionario_Beneficiario_3
    FOREIGN KEY (fk_Funcionario_ID_Funcionario)
    REFERENCES Funcionario (ID_Funcionario)
    ON DELETE NO ACTION;
 
ALTER TABLE Interconecta_Produto_Setor_Funcionario_Beneficiario ADD CONSTRAINT FK_Interconecta_Produto_Setor_Funcionario_Beneficiario_4
    FOREIGN KEY (fk_Beneficiario_ID_Beneficiario)
    REFERENCES Beneficiario (ID_Beneficiario)
    ON DELETE NO ACTION;
 
ALTER TABLE Trabalha ADD CONSTRAINT FK_Trabalha_1
    FOREIGN KEY (fk_Funcionario_ID_Funcionario)
    REFERENCES Funcionario (ID_Funcionario)
    ON DELETE RESTRICT;
 
ALTER TABLE Trabalha ADD CONSTRAINT FK_Trabalha_2
    FOREIGN KEY (fk_Setor_ID_Setor)
    REFERENCES Setor (ID_Setor)
    ON DELETE RESTRICT;
 
ALTER TABLE Nota_Funcionario ADD CONSTRAINT FK_Nota_Funcionario_1
    FOREIGN KEY (fk_Nota_ID_Nota)
    REFERENCES Nota (ID_Nota)
    ON DELETE RESTRICT;
 
ALTER TABLE Nota_Funcionario ADD CONSTRAINT FK_Nota_Funcionario_2
    FOREIGN KEY (fk_Funcionario_ID_Funcionario)
    REFERENCES Funcionario (ID_Funcionario)
    ON DELETE RESTRICT;
