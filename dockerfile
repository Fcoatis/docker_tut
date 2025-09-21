# Etapa final com Python slim
FROM python:3.13-slim-bookworm

# Copia o binário do uv (do repositório oficial do Astral)
COPY --from=ghcr.io/astral-sh/uv:0.8.11 /uv /uvx /bin/

# Cria diretório de trabalho
WORKDIR /app

# Copiar só os arquivos de lock e config primeiro (cache de dependências)
COPY pyproject.toml uv.lock ./

# Instalar dependências (baseadas no lockfile)
RUN uv sync --frozen --no-dev

# Agora copia o código da aplicação
COPY . .

# Expor porta do FastAPI
EXPOSE 8000

# Comando de inicialização
CMD ["uv", "run", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
