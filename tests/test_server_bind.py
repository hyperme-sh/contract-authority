from unittest.mock import Mock

import pytest
import uvicorn

import hypermesh_contract_authority as authority


@pytest.mark.parametrize(
    ("args", "expected_host"),
    [
        ([], "127.0.0.1"),
        (["--bind-host", "0.0.0.0"], "0.0.0.0"),
    ],
    ids=["standalone-default", "explicit-container-bind"],
)
def test_server_bind(monkeypatch, tmp_path, args, expected_host):
    token = tmp_path / "token"
    token.write_text("unit-test-only", encoding="utf-8")
    database_url = tmp_path / "database-url"
    database_url.write_text("postgresql://fixture/authority", encoding="utf-8")

    monkeypatch.setenv("CONTRACT_AUTHORITY_TOKEN_FILE", str(token))
    monkeypatch.setenv("CONTRACT_AUTHORITY_DATABASE_URL_FILE", str(database_url))
    monkeypatch.setattr("sys.argv", ["hypermesh-contract-authority", *args])
    create_app = Mock()
    run = Mock()
    monkeypatch.setattr(authority, "create_app", create_app)
    monkeypatch.setattr(uvicorn, "run", run)

    authority.main()

    create_app.assert_called_once_with(dsn="postgresql://fixture/authority", token="unit-test-only")
    run.assert_called_once_with(create_app.return_value, host=expected_host, port=8080, access_log=False)
