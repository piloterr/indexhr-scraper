<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Index Oglasi Scraper API by Piloterr – scrape Index Oglasi data as JSON" width="100%"></a>
</p>

# Index Oglasi Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Index Oglasi Scraper API** lets you extract public data from Index Oglasi as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Index Oglasi Ad API** — Read one Index Oglasi classified, including its price, place, description, photos, and seller.
- **Index Oglasi Search API** — List Index Oglasi homes and classifieds for a keyword or a search URL, with price, place, and date.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Index Oglasi Ad API](#index-oglasi-ad-api) | `/v2/indexhr/ad` | 200 | Read one Index Oglasi classified, including its price, place, description, photos, and seller. |
| [Index Oglasi Search API](#index-oglasi-search-api) | `/v2/indexhr/search` | 200 | List Index Oglasi homes and classifieds for a keyword or a search URL, with price, place, and date. |

## Table of contents

- [How it works](#how-it-works)
- [Index Oglasi Ad API](#index-oglasi-ad-api)
- [Index Oglasi Search API](#index-oglasi-search-api)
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

## Index Oglasi Ad API

Read one Index Oglasi classified, including its price, place, description, photos, and seller.

`GET | POST https://api.piloterr.com/v2/indexhr/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Classified URL under /oglasi/ containing /oglas/. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/indexhr/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.index.hr/oglasi/nekretnine/prodaja-kuca/oglas/kuca-imanje-knezevi-vinogradi/7515912",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type IndexOglasiAd = {
  id?: string;
  url?: string;
  area?: number;
  name?: string;
  image?: string;
  price?: number;
  rooms?: number;
  images?: string[];
  toilets?: number;
  location?: string;
  lot_area?: number;
  bathrooms?: number;
  posted_at?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  categories?: string[];
  updated_at?: string;
  year_built?: number;
  description?: string;
  seller_name?: string;
  price_display?: string;
  price_per_sqm?: number;
  property_type?: string;
  previous_price?: number;
  price_per_sqm_display?: string;
  previous_price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.index.hr/oglasi/nekretnine/prodaja-kuca/oglas/kuca-imanje-knezevi-vinogradi/7515912",
});

const response = await fetch(`https://api.piloterr.com/v2/indexhr/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as IndexOglasiAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/indexhr/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.index.hr/oglasi/nekretnine/prodaja-kuca/oglas/kuca-imanje-knezevi-vinogradi/7515912"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "7515912",
  "url": "https://www.index.hr/oglasi/nekretnine/prodaja-kuca/oglas/kuca-imanje-knezevi-vinogradi/7515912",
  "area": 150,
  "name": "Kuća-imanje-Kneževi Vinogradi",
  "image": "https://www.index.hr/oglasi/api/image/direct/d4d47879-abc9-4420-227f-08df04dd1b5c/7c2297f9-5132-425b-9483-afb2d1037059.jpg",
  "price": 230000,
  "rooms": 4,
  "images": [
    "https://www.index.hr/oglasi/api/image/direct/d4d47879-abc9-4420-227f-08df04dd1b5c/7c2297f9-5132-425b-9483-afb2d1037059.jpg"
  ],
  "toilets": 3,
  "location": "Kneževi Vinogradi, Osječko-baranjska",
  "lot_area": 6500,
  "bathrooms": 2,
  "posted_at": "2026-08-28",
  "attributes": [
    {
      "name": "Godina izgradnje",
      "value": "1937"
    },
    {
      "name": "Broj soba",
      "value": "4"
    }
  ],
  "categories": [
    "Nekretnine",
    "Prodaja kuća"
  ],
  "updated_at": "2026-12-14",
  "year_built": 1937,
  "description": "U mirnom, sunčanom kraju, udaljenom od gradske gužve a blizu svih sadržaja, nudimo na prodaju uređenu porodičnu kuću s prostranim dvorišt…",
  "seller_name": "example",
  "price_display": "230.000 €",
  "price_per_sqm": 1533,
  "property_type": "Samostojeća",
  "previous_price": 295000,
  "price_per_sqm_display": "1.533 €/m²",
  "previous_price_display": "295.000 €"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `area` | integer |  |
| `name` | string |  |
| `image` | string |  |
| `price` | integer |  |
| `rooms` | integer |  |
| `images` | string[] |  |
| `toilets` | integer |  |
| `location` | string |  |
| `lot_area` | integer |  |
| `bathrooms` | integer |  |
| `posted_at` | string |  |
| `attributes[]` | object[] |  |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `categories` | string[] |  |
| `updated_at` | string |  |
| `year_built` | integer |  |
| `description` | string |  |
| `seller_name` | string |  |
| `price_display` | string |  |
| `price_per_sqm` | integer |  |
| `property_type` | string |  |
| `previous_price` | integer |  |

## Index Oglasi Search API

List Index Oglasi homes and classifieds for a keyword or a search URL, with price, place, and date.

`GET | POST https://api.piloterr.com/v2/indexhr/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or an Index Oglasi search URL under /oglasi/. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/indexhr/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.index.hr/oglasi/nekretnine/prodaja-stanova/gid/1",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type IndexOglasiSearch = {
  results?: {
    id?: string;
    url?: string;
    area?: number;
    name?: string;
    image?: string;
    price?: number;
    location?: string;
    promoted?: boolean;
    posted_at?: string;
    year_built?: number;
    price_display?: string;
    price_per_sqm?: number;
    previous_price?: number;
    price_per_sqm_display?: string;
    previous_price_display?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "https://www.index.hr/oglasi/nekretnine/prodaja-stanova/gid/1",
});

const response = await fetch(`https://api.piloterr.com/v2/indexhr/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as IndexOglasiSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/indexhr/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.index.hr/oglasi/nekretnine/prodaja-stanova/gid/1"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "7515912",
      "url": "https://www.index.hr/oglasi/nekretnine/prodaja-kuca/oglas/kuca-imanje-knezevi-vinogradi/7515912",
      "area": 150,
      "name": "Kuća-imanje-Kneževi Vinogradi",
      "image": "https://www.index.hr/oglasi/api/image/direct/d4d47879-abc9-4420-227f-08df04dd1b5c/7c2297f9-5132-425b-9483-afb2d1037059.jpg?m=card_large",
      "price": 230000,
      "location": "Kneževi Vinogradi",
      "promoted": true,
      "posted_at": "2026-08-28",
      "year_built": 1937,
      "price_display": "230.000 €",
      "price_per_sqm": 1533,
      "previous_price": 295000,
      "price_per_sqm_display": "1.533 €/m²",
      "previous_price_display": "295.000 €"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 12,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].area` | integer |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].location` | string |  |
| `results[].promoted` | boolean |  |
| `results[].posted_at` | string |  |
| `results[].year_built` | integer |  |
| `results[].price_display` | string |  |
| `results[].price_per_sqm` | integer |  |
| `results[].previous_price` | integer |  |
| `results[].price_per_sqm_display` | string |  |
| `results[].previous_price_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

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
- **One API key, hundreds of sources** — Index Oglasi plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Index Oglasi?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/indexhr/ad` **200**, `/v2/indexhr/search` **200**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Index Oglasi API return?

Each endpoint returns structured JSON: **Index Oglasi Ad** — `id`, `url`, `area`, `name`, `image`, `price`; **Index Oglasi Search** — `results[]`, `results[].id`, `results[].url`, `results[].area`, `results[].name`, `results[].image`.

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

<sub>Index Oglasi is a trademark of its respective owner. This repository is not affiliated with or endorsed by Index Oglasi. Examples are released under the MIT license.</sub>
