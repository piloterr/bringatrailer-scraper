<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=bringatrailer-scraper"><img src="images/banner.png" alt="Bring a Trailer Scraper API by Piloterr – scrape Bring a Trailer data as JSON" width="100%"></a>
</p>

# Bring a Trailer Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=bringatrailer-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Bring a Trailer Scraper API** lets you extract public data from Bring a Trailer as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Bring a Trailer Lot API** — Get a Bring a Trailer auction lot from its URL: bid, bid count, status, seller, location, VIN, mileage and description, for car valuation.
- **Bring a Trailer Search API** — Search Bring a Trailer auctions by keyword or page URL and get each lot's title, link, image, country, bid and end time, for market tracking.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Bring a Trailer Lot API](#bring-a-trailer-lot-api) | `/v2/bringatrailer/lot` | 100 | Get a Bring a Trailer auction lot from its URL |
| [Bring a Trailer Search API](#bring-a-trailer-search-api) | `/v2/bringatrailer/search` | 100 | Search Bring a Trailer auctions by keyword or page URL and get each lot's title, link, image, country, bid and end time, for market tracking. |

## Table of contents

- [How it works](#how-it-works)
- [Bring a Trailer Lot API](#bring-a-trailer-lot-api)
- [Bring a Trailer Search API](#bring-a-trailer-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=bringatrailer-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Bring a Trailer Lot API

Get a Bring a Trailer auction lot from its URL: bid, bid count, status, seller, location, VIN, mileage and description, for car valuation.

`GET | POST https://api.piloterr.com/v2/bringatrailer/lot` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of one auction lot on bringatrailer.com, containing /listing/, such as a url value returned by Bring a Trailer Search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/bringatrailer/lot",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://bringatrailer.com/listing/2017-porsche-cayenne-25/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BringATrailerLot = {
  id?: string;
  url?: string;
  vin?: string;
  year?: number;
  image?: string;
  title?: string;
  seller?: string;
  status?: string;
  currency?: string;
  location?: string;
  bid_count?: number;
  no_reserve?: boolean;
  current_bid?: number;
  description?: string;
  mileage_display?: string;
  current_bid_display?: string;
};

const params = new URLSearchParams({
  "query": "https://bringatrailer.com/listing/2017-porsche-cayenne-25/",
});

const response = await fetch(`https://api.piloterr.com/v2/bringatrailer/lot?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BringATrailerLot;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/bringatrailer/lot
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://bringatrailer.com/listing/2017-porsche-cayenne-25/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "277092",
  "url": "https://bringatrailer.com/listing/2017-porsche-cayenne-25/",
  "vin": "WP1AA2A26HKA86233",
  "year": 2017,
  "image": "https://bringatrailer.com/wp-content/uploads/2026/11/IMG_1725-scaled-copy-2026-11-20-uyn-5ea82555e8b2bb53736685a7e133dc50.jpg",
  "title": "2017 Porsche Cayenne Platinum Edition",
  "seller": "example",
  "status": "ended",
  "currency": "USD",
  "location": "Saint Cloud, Florida 34771",
  "bid_count": 29,
  "no_reserve": true,
  "current_bid": 21000,
  "description": "This 2017 Porsche Cayenne Platinum Edition is finished in Black over Black leather and has 64k miles. It is equipped with heated GTS Spor…",
  "mileage_display": "64k Miles",
  "current_bid_display": "$21,000"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Lot number shown on the page. |
| `url` | string | Canonical URL of the lot. |
| `vin` | string | Chassis number or VIN listed for the vehicle. |
| `year` | integer | Model year when the title starts with it, otherwise null. |
| `image` | string | URL of the main photo. |
| `title` | string | Title of the lot. |
| `seller` | string | Username of the seller. |
| `status` | string | ended once the auction is over, otherwise live. |
| `currency` | string | Currency code of the amount, such as USD. |
| `location` | string | Location of the vehicle as written on the page. |
| `bid_count` | integer | Number of bids placed. |
| `no_reserve` | boolean | True when the lot is announced as No Reserve. |
| `current_bid` | integer | Amount shown in the bid panel, as an integer. |
| `description` | string | Description of the vehicle written for the auction. |
| `mileage_display` | string | Mileage as written on the page, such as 64k Miles. |
| `current_bid_display` | string | The same amount as written on the page, such as $21,000. |

## Bring a Trailer Search API

Search Bring a Trailer auctions by keyword or page URL and get each lot's title, link, image, country, bid and end time, for market tracking.

`GET | POST https://api.piloterr.com/v2/bringatrailer/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword, or the URL of a listing page on bringatrailer.com (not a single lot URL), up to 500 characters. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/bringatrailer/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "porsche",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BringATrailerSearch = {
  results?: {
    id?: string;
    url?: string;
    image?: string;
    title?: string;
    country?: string;
    ends_at?: string;
    excerpt?: string;
    premium?: boolean;
    currency?: string;
    no_reserve?: boolean;
    current_bid?: number;
    current_bid_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "porsche",
});

const response = await fetch(`https://api.piloterr.com/v2/bringatrailer/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BringATrailerSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/bringatrailer/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "porsche"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "127973624",
      "url": "https://bringatrailer.com/listing/1994-porsche-911-turbo-s-x85-flachbau/",
      "image": "https://bringatrailer.com/wp-content/uploads/2026/11/IMG_0459-36f49a38b59d5b0b5dadecd7f98af88b.jpg?w=470&h=318&crop=1",
      "title": "19k-Mile 1994 Porsche 911 Turbo S 3.6 X85 Flachbau",
      "country": "USA",
      "ends_at": "2026-12-28T18:10:00+00:00",
      "excerpt": "This 1994 Porsche 911 Turbo S 3.6 is one of 39 produced by Porsche Exclusive Manufaktur for the US market with the factory X85 Flachbau (…",
      "premium": true,
      "currency": "USD",
      "no_reserve": false,
      "current_bid": 600000,
      "current_bid_display": "USD $600,000"
    },
    {
      "id": "128841269",
      "url": "https://bringatrailer.com/listing/1991-porsche-911-turbo-110/",
      "image": "https://bringatrailer.com/wp-content/uploads/2026/12/Web_50957_1991_Porsche_911_Turbo-12-copy-2026-12-15-x1f-6ab56352d082537758f174cda2ab…",
      "title": "32k-Kilometer, RoW 1991 Porsche 911 Turbo WLS",
      "country": "USA",
      "ends_at": "2026-12-28T18:15:00+00:00",
      "excerpt": "This European-market 1991 Porsche 911 Turbo was ordered new through Porsche Zentrum Wuppertal in Germany with a lowered suspension, a lim…",
      "premium": true,
      "currency": "USD",
      "no_reserve": false,
      "current_bid": 200000,
      "current_bid_display": "USD $200,000"
    }
  ],
  "pagination": {
    "next": "https://bringatrailer.com/porsche/?pagedl=2",
    "page": 1,
    "per_page": 79,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Lots shown on the page: id, title, url, image, country, excerpt, current_bid, current_bid_display, currency, no_reserve, premium and ends_at (ISO 8601, UTC). |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].title` | string |  |
| `results[].country` | string |  |
| `results[].ends_at` | string |  |
| `results[].excerpt` | string |  |
| `results[].premium` | boolean |  |
| `results[].currency` | string |  |
| `results[].no_reserve` | boolean |  |
| `results[].current_bid` | integer |  |
| `results[].current_bid_display` | string |  |
| `pagination` | object | page number, per_page (lots returned by this call), total_results and total_pages (null) and next (next-page link published by the site, or null). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Lot | Search |
|---|---|---|
| cURL (Bash) | [`lot`](examples/curl/lot.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`lot`](examples/php/lot.php) | [`search`](examples/php/search.php) |
| C# | [`lot`](examples/csharp/Lot.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`lot`](examples/go/lot.go) | [`search`](examples/go/search.go) |
| Java | [`lot`](examples/java/LotExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`lot`](examples/ruby/lot.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`lot`](examples/nodejs/lot.mjs) | [`search`](examples/nodejs/search.mjs) |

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
- **One API key, hundreds of sources** — Bring a Trailer plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=bringatrailer-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Bring a Trailer?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/bringatrailer/lot` **100**, `/v2/bringatrailer/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=bringatrailer-scraper) for plans.

### What data does the Bring a Trailer API return?

Each endpoint returns structured JSON: **Bring a Trailer Lot** — `id`, `url`, `vin`, `year`, `image`, `title`; **Bring a Trailer Search** — `results[]`, `results[].id`, `results[].url`, `results[].image`, `results[].title`, `results[].country`.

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=bringatrailer-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=bringatrailer-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=bringatrailer-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=bringatrailer-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Bring a Trailer is a trademark of its respective owner. This repository is not affiliated with or endorsed by Bring a Trailer. Examples are released under the MIT license.</sub>
