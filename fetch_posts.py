#!/usr/bin/env python3
"""Fetch sample posts from JSONPlaceholder and save the JSON response."""
import json
from pathlib import Path
from urllib.request import urlopen, Request

API_URL = "https://jsonplaceholder.typicode.com/posts?_limit=5"
OUTPUT_FILE = Path(__file__).with_name("api_response.json")


def main():
    request = Request(API_URL, headers={"User-Agent": "DeveloperPortfolio/1.0"})
    try:
        with urlopen(request, timeout=20) as response:
            status = response.status
            payload = json.loads(response.read().decode("utf-8"))
    except Exception as error:
        print(f"API request failed: {error}")
        print("Check your internet connection and run the script again.")
        return

    OUTPUT_FILE.write_text(json.dumps(payload, indent=2), encoding="utf-8")
    print(f"HTTP status: {status}")
    print(f"Posts received: {len(payload)}")
    print(f"JSON saved to: {OUTPUT_FILE}")
    if payload:
        print("\nFirst post title:")
        print(payload[0].get("title", "(no title)"))


if __name__ == "__main__":
    main()
