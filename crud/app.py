import os
from flask import Flask, render_template, request, redirect, url_for, flash
import pyodbc

app = Flask(__name__)
app.secret_key = "chave_secreta_assistencia"

# CONFIGURAÇÃO DO SQL SERVER (Docker - Autenticação SQL)
SERVER = os.getenv("DB_SERVER", "localhost,1433")
DATABASE = os.getenv("DB_DATABASE", "teste_trab_final")
USERNAME = os.getenv("DB_USER", "sa")
PASSWORD = os.getenv("DB_PASSWORD", "Docker07*12")

CONN_STR = (
    f"DRIVER={{ODBC Driver 18 for SQL Server}};"
    f"SERVER={SERVER};"
    f"DATABASE={DATABASE};"
    f"UID={USERNAME};"
    f"PWD={PASSWORD};"
    f"TrustServerCertificate=yes;"
)


def get_connection():
    return pyodbc.connect(CONN_STR)


@app.route("/", methods=["GET"])
def index():
    edit_id = request.args.get("edit", type=int)
    cliente_edicao = None

    with get_connection() as conn:
        cursor = conn.cursor()
        cursor.execute("""
            SELECT cod_cliente, nome, cpf_cnpj, telefone, email, cidade, data_cadastro
            FROM dbo.cliente
            ORDER BY cod_cliente DESC
        """)
        clientes = cursor.fetchall()

        if edit_id:
            cursor.execute("""
                SELECT cod_cliente, nome, cpf_cnpj, telefone, email, cidade
                FROM dbo.cliente
                WHERE cod_cliente = ?
            """, (edit_id,))
            cliente_edicao = cursor.fetchone()

    return render_template("index.html", clientes=clientes, cliente_edicao=cliente_edicao)


@app.route("/salvar", methods=["POST"])
def salvar():
    cod_cliente = request.form.get("cod_cliente")
    nome = request.form.get("nome").strip()
    cpf_cnpj = request.form.get("cpf_cnpj").strip()
    telefone = request.form.get("telefone").strip()
    email = request.form.get("email").strip() or None
    cidade = request.form.get("cidade").strip()

    try:
        with get_connection() as conn:
            cursor = conn.cursor()
            if cod_cliente:  # UPDATE
                cursor.execute("""
                    UPDATE dbo.cliente
                    SET nome = ?, cpf_cnpj = ?, telefone = ?, email = ?, cidade = ?
                    WHERE cod_cliente = ?
                """, (nome, cpf_cnpj, telefone, email, cidade, int(cod_cliente)))
                flash("Cliente atualizado com sucesso!", "success")
            else:  # INSERT
                cursor.execute("""
                    INSERT INTO dbo.cliente (nome, cpf_cnpj, telefone, email, cidade)
                    VALUES (?, ?, ?, ?, ?)
                """, (nome, cpf_cnpj, telefone, email, cidade))
                flash("Cliente cadastrado com sucesso!", "success")
            conn.commit()
    except pyodbc.IntegrityError:
        flash("Erro: Já existe um cliente cadastrado com esse CPF/CNPJ.", "danger")
    except Exception as e:
        flash(f"Erro ao salvar cliente: {e}", "danger")

    return redirect(url_for("index"))


@app.route("/excluir/<int:cod_cliente>", methods=["POST"])
def excluir(cod_cliente):
    try:
        with get_connection() as conn:
            cursor = conn.cursor()
            cursor.execute("DELETE FROM dbo.cliente WHERE cod_cliente = ?", (cod_cliente,))
            conn.commit()
            flash("Cliente excluído com sucesso!", "success")
    except pyodbc.IntegrityError:
        flash("Não é possível excluir: este cliente possui equipamentos vinculados.", "danger")
    except Exception as e:
        flash(f"Erro ao excluir: {e}", "danger")

    return redirect(url_for("index"))


if __name__ == "__main__":
    app.run(debug=True)