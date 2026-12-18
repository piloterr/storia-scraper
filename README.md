<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Storia Scraper API by Piloterr – scrape Storia data as JSON" width="100%"></a>
</p>

# Storia Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Storia Scraper API** lets you extract public data from Storia as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Storia Property API** — Read one Storia apartment in Romania, including price, rooms, area, description, images, and seller.
- **Storia Search API** — Search Storia apartments for sale in Romania by location or results URL, with price, rooms, and area.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Storia Property API](#storia-property-api) | `/v2/storia/property` | 100 | Read one Storia apartment in Romania, including price, rooms, area, description, images, and seller. |
| [Storia Search API](#storia-search-api) | `/v2/storia/search` | 100 | Search Storia apartments for sale in Romania by location or results URL, with price, rooms, and area. |

## Table of contents

- [How it works](#how-it-works)
- [Storia Property API](#storia-property-api)
- [Storia Search API](#storia-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Storia Property API

Read one Storia apartment in Romania, including price, rooms, area, description, images, and seller.

`GET | POST https://api.piloterr.com/v2/storia/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Storia property URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/storia/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.storia.ro/ro/oferta/apartament-4-camere-unic-triplea-residence-126-mp-utili-2-parcri-IDJvp9",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type StoriaProperty = {
  id?: string;
  url?: string;
  name?: string;
  floor?: string;
  image?: string;
  price?: number;
  rooms?: number;
  images?: string[];
  market?: string;
  street?: string;
  area_sqm?: number;
  currency?: string;
  latitude?: number;
  location?: string;
  longitude?: number;
  posted_at?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  updated_at?: string;
  year_built?: number;
  description?: string;
  seller_name?: string;
  seller_type?: string;
  transaction?: string;
  price_display?: string;
  price_per_sqm?: number;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://www.storia.ro/ro/oferta/apartament-4-camere-unic-triplea-residence-126-mp-utili-2-parcri-IDJvp9",
});

const response = await fetch(`https://api.piloterr.com/v2/storia/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as StoriaProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/storia/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.storia.ro/ro/oferta/apartament-4-camere-unic-triplea-residence-126-mp-utili-2-parcri-IDJvp9"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "10849327",
  "url": "https://www.storia.ro/ro/oferta/apartament-4-camere-unic-triplea-residence-126-mp-utili-2-parcri-IDJvp9",
  "name": "Apartament 4 Camere Unic Triplea Residence | 126 mp utili | 2 parcări",
  "floor": "4",
  "image": "https://ireland.apollo.olxcdn.com/v1/files/eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJmbiI6ImYwbzNnenV0eXpyci1FQ09TWVNURU0iLCJ3IjpbeyJmbiI6I…",
  "price": 339000,
  "rooms": 4,
  "images": [
    "https://ireland.apollo.olxcdn.com/v1/files/eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJmbiI6ImYwbzNnenV0eXpyci1FQ09TWVNURU0iLCJ3IjpbeyJmbiI6I…"
  ],
  "market": "secondary",
  "street": "Aleea Muza Adormita",
  "area_sqm": 125,
  "currency": "EUR",
  "latitude": 44.423416,
  "location": "Brancusi, Sectorul 6, Bucuresti",
  "longitude": 26.00699,
  "posted_at": "2026-12-14",
  "attributes": [
    {
      "name": "m",
      "value": "125 m²"
    },
    {
      "name": "market",
      "value": "secondary"
    }
  ],
  "updated_at": "2026-12-18",
  "year_built": 2019,
  "description": "Pinwell Realty vă propune spre vânzare o proprietate cu o poveste aparte în Triplea Residence: două apartamente de câte două camere, reun…",
  "seller_name": "example",
  "seller_type": "agency",
  "transaction": "sell",
  "price_display": "339 000 €",
  "price_per_sqm": 2712
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `name` | string |  |
| `floor` | string |  |
| `image` | string |  |
| `price` | integer |  |
| `rooms` | integer |  |
| `images` | string[] |  |
| `market` | string |  |
| `street` | string |  |
| `area_sqm` | integer |  |
| `currency` | string |  |
| `latitude` | number |  |
| `location` | string |  |
| `longitude` | number |  |
| `posted_at` | string |  |
| `attributes[]` | object[] |  |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `updated_at` | string |  |
| `year_built` | integer |  |
| `description` | string |  |
| `seller_name` | string |  |
| `seller_type` | string |  |
| `transaction` | string |  |

## Storia Search API

Search Storia apartments for sale in Romania by location or results URL, with price, rooms, and area.

`GET | POST https://api.piloterr.com/v2/storia/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Location keyword or a Storia results URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/storia/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "bucuresti",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type StoriaSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    floor?: string;
    image?: string;
    price?: number;
    rooms?: number;
    area_sqm?: number;
    currency?: string;
    location?: string;
    posted_at?: string;
    seller_name?: string;
    seller_type?: string;
    transaction?: string;
    price_display?: string;
    price_per_sqm?: number;
    property_type?: string;
    price_per_sqm_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "bucuresti",
});

const response = await fetch(`https://api.piloterr.com/v2/storia/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as StoriaSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/storia/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "bucuresti"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "10849327",
      "url": "https://www.storia.ro/ro/oferta/apartament-4-camere-unic-triplea-residence-126-mp-utili-2-parcri-IDJvp9",
      "name": "Apartament 4 Camere Unic Triplea Residence | 126 mp utili | 2 parcări",
      "floor": "4",
      "image": "https://ireland.apollo.olxcdn.com/v1/files/eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJmbiI6ImYwbzNnenV0eXpyci1FQ09TWVNURU0iLCJ3IjpbeyJmbiI6I…",
      "price": 339000,
      "rooms": 4,
      "area_sqm": 125,
      "currency": "EUR",
      "location": "Brancusi, Sectorul 6, Bucuresti",
      "posted_at": "2026-12-14",
      "seller_name": "example",
      "seller_type": "agency",
      "transaction": "sell",
      "price_display": "339 000 €",
      "price_per_sqm": 2712,
      "property_type": "apartment",
      "price_per_sqm_display": "2712 €/m²"
    }
  ],
  "pagination": {
    "next": "https://www.storia.ro/ro/rezultate/vanzare/apartament/toata-romania?page=2",
    "page": 1,
    "per_page": 37,
    "total_pages": 2035,
    "total_results": 73260
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].floor` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].rooms` | integer |  |
| `results[].area_sqm` | integer |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].posted_at` | string |  |
| `results[].seller_name` | string |  |
| `results[].seller_type` | string |  |
| `results[].transaction` | string |  |
| `results[].price_display` | string |  |
| `results[].price_per_sqm` | integer |  |
| `results[].property_type` | string |  |
| `results[].price_per_sqm_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Storia plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Storia?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/storia/property` **100**, `/v2/storia/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Storia API return?

Each endpoint returns structured JSON: **Storia Property** — `id`, `url`, `name`, `floor`, `image`, `price`; **Storia Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].floor`, `results[].image`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Storia is a trademark of its respective owner. This repository is not affiliated with or endorsed by Storia. Examples are released under the MIT license.</sub>
