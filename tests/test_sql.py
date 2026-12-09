from pathlib import Path

BASE = Path(__file__).resolve().parents[1] / "sql"

def test_schema_tem_tabelas_principais():
    schema = (BASE / "01_schema.sql").read_text(encoding="utf-8")
    for tabela in ["clientes", "produtos", "pedidos", "itens_pedido"]:
        assert f"CREATE TABLE {tabela}" in schema

def test_consultas_usam_join_e_group_by():
    consultas = (BASE / "consultas.sql").read_text(encoding="utf-8").upper()
    assert "JOIN" in consultas and "GROUP BY" in consultas
