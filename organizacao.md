# Consigo acessar o header:
```json
{'Date': 'Thu, 26 Feb 2026 14:32:46 GMT', 'Content-Type': 'text/html', 'Content-Length': '2412', 'Connection': 'keep-alive', 'Last-Modified': 'Mon, 09 Feb 2026 21:37:14 GMT', 'ETag': '"cf5a7641c9adc1:0"', 'frame-ancestors': "'self' https://*.bcb.gov.br", 'X-Content-Type-Options': "'nosniff'", 'Cache-Control': 'max-age=90', 'Strict-Transport-Security': 'max-age=16070400; includeSubDomains', 'x-azure-ref': '20260226T143246Z-158bbc48cf69tpd9hC1GRU7wq80000000510000000005cag', 'x-fd-int-roxy-purgeid': '0', 'X-Cache': 'TCP_REVALIDATED_HIT', 'X-Cache-Info': 'L1_T2', 'Accept-Ranges': 'bytes'}
```

# O site é js e não HTML puro e por isso não tenho acesso a tabela apenas com reuquests e bs4.

# O que eu preciso estrutura para a LLM?
- Quero acessar o site "bcb_selic = requests.get("https://www.bcb.gov.br/controleinflacao/historicotaxasjuros")"
- Quero recuperar apenas uma tabela de id="historicotaxasjuros" do HTMl
- Não posso só usar BS4 com request por conta do site ser JS.
- E tenho acesso ao header.
- Como posso usar o que tenho 
