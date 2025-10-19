from prometheus_client import start_http_server, Gauge
import requests, time, os, logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")

SYMBOLS = os.getenv("SYMBOLS", "BTCEUR,ETHEUR").split(",")
INTERVAL = int(os.getenv("INTERVAL", "30"))

PRICE = Gauge("binance_price", "Current Binance price", ["symbol"])
VOLUME_24H = Gauge("binance_volume_24h", "24h trading volume", ["symbol"])
CHANGE_24H = Gauge("binance_change_24h", "24h percent change", ["symbol"])

def scrape():
    resp = requests.get("https://api.binance.com/api/v3/ticker/24hr", timeout=10)
    data = resp.json()
    symbols = {item["symbol"]: item for item in data}
    for sym in SYMBOLS:
        d = symbols.get(sym)
        if d:
            PRICE.labels(sym).set(float(d["lastPrice"]))
            VOLUME_24H.labels(sym).set(float(d["volume"]))
            CHANGE_24H.labels(sym).set(float(d["priceChangePercent"]))
            logging.info(f"Updated {sym}: {d['lastPrice']} EUR ({d['priceChangePercent']}%)")
        else:
            logging.warning(f"Symbol {sym} not found on Binance")

if __name__ == "__main__":
    logging.info(f"Starting Binance exporter for {SYMBOLS}")
    start_http_server(8000)
    while True:
        try:
            scrape()
        except Exception as e:
            logging.error(e)
        time.sleep(INTERVAL)
