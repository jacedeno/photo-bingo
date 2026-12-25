<h1 align="center">🎄 Photo Bingo</h1>
<p align="center"><em>A Christmas party photo bingo for phones.<br>Find the people, take the selfies, fill the card, shout BINGO!</em></p>

<p align="center">
  <a href="https://bingo.geekendzone.net"><img src="docs/cover.png" alt="Photo Bingo: the start screen and a half-filled 3x3 card on two phones" width="100%"></a>
</p>

<p align="center">
  <a href="https://bingo.geekendzone.net"><img src="https://img.shields.io/badge/play-bingo.geekendzone.net-2ea44f?style=flat-square" alt="Play: bingo.geekendzone.net"></a>
  <a href="#how-to-play"><img src="https://img.shields.io/badge/challenges-28-1f6feb?style=flat-square" alt="Challenges: 28"></a>
  <a href="#privacy"><img src="https://img.shields.io/badge/photos-stay%20on%20your%20phone-2ea44f?style=flat-square" alt="Photos: stay on your phone"></a>
  <img src="https://img.shields.io/badge/languages-ES%20%7C%20EN-8957e5?style=flat-square" alt="Languages: Spanish and English">
</p>
<p align="center">
  <img src="https://img.shields.io/badge/HTML-single%20file-e34f26?style=flat-square&logo=html5&logoColor=white" alt="HTML: single file">
  <img src="https://img.shields.io/badge/JavaScript-no%20framework-f7df1e?style=flat-square&logo=javascript&logoColor=black" alt="JavaScript: no framework">
  <img src="https://img.shields.io/badge/Cloudflare-Workers-f38020?style=flat-square&logo=cloudflare&logoColor=white" alt="Cloudflare Workers">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/jacedeno/photo-bingo?style=flat-square" alt="License"></a>
  <img src="https://img.shields.io/github/last-commit/jacedeno/photo-bingo?style=flat-square" alt="Last commit">
</p>

## How to play

1. Open **[bingo.geekendzone.net](https://bingo.geekendzone.net)** on your phone and type your name.
2. You get a random 3×3 card: someone born in another country, someone who wears your shoe size, someone who can make hallacas...
3. Find a person who matches a square and take a photo together.
4. Stuck on a square? You can swap one, one time only.
5. The first to complete all 9 photos wins. Shout **BINGO!** and show your card.

| Start | Card in English | Card in Spanish |
|:---:|:---:|:---:|
| <img src="docs/start-en.png" width="240" alt="Start screen with the rules"> | <img src="docs/card-en.png" width="240" alt="Card in English with 5 of 9 photos"> | <img src="docs/card-es.png" width="240" alt="Card in Spanish with 5 of 9 photos"> |

<sub>The photos in these screenshots are illustrations.</sub>

## Privacy

There is no account, no database and no upload. Photos are resized in the browser and saved in
that phone's IndexedDB, so a reload keeps the card. "Share my card" builds a single image on the
phone; the player decides who gets it.

## Make it yours

The whole game is [`public/index.html`](public/index.html). Edit the `ITEMS` list to change the
challenges (emoji, Spanish, English; minimum 9):

```js
["🎸","Toca un instrumento","Plays an instrument"],
```

Try it locally with any static server:

```bash
python3 -m http.server -d public 8000
```

## Deploy

It runs on Cloudflare Workers static assets, with no Worker script. Change `name` and the
`routes` hostname in [`wrangler.jsonc`](wrangler.jsonc) to your own, then:

```bash
export CLOUDFLARE_API_TOKEN=... CLOUDFLARE_ACCOUNT_ID=...
./deploy.sh
```

## License

[MIT](LICENSE)

---

<p align="center">Built by Jose Cedeno · <a href="https://geekendzone.com">geekendzone.com</a> · <a href="https://www.linkedin.com/in/joseangelcedeno/">LinkedIn</a></p>
