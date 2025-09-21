import yfinance as yf
from fastapi import FastAPI

app = FastAPI()

@app.get('/download_ticker/{ticker}')
def download_ticker(ticker: str):
    data = yf.download(ticker, period="5y")
    data.to_csv('data.csv')

    return 'success'
