# ccreward

Find out exactly how many points, miles or cashback you earn on any transaction with Indian 🇮🇳 and Singapore 🇸🇬 credit cards. Ask in plain language, and ccreward resolves your card, looks up the merchant category code (MCC), asks any card-specific questions, and returns the exact reward computed by [ccreward.app](https://ccreward.app).

## What it does

- **Reward calculation** for a card, amount and merchant, including caps, accelerated categories and foreign-currency spends.
- **Best card for a purchase** across the cards you name, or the cards saved in your ccreward account.
- **Card search and details**. Short forms like DCB, M4B, EPM, WWMC and PRVI work.
- **Merchant MCC lookup**, for example "What's the MCC for Swiggy?"
- **Transfer partners and routes** to airline and hotel programs, for example "Who transfers to KrisFlyer?"
- **Saved cards**: list, add, update or remove cards in your ccreward account, only when you ask and after you confirm.

## Example prompts

- How many points do I earn for ₹5,000 spent on Singapore Airlines using my Axis Atlas card?
- I have HDFC Infinia, Axis Atlas and SBI Cashback. Which one should I use for a ₹5,000 restaurant bill?
- How many miles do I get for S$200 on UOB PRVI Miles at a Marriott hotel in Singapore?
- Which airlines can I transfer Axis Atlas EDGE Miles to?

## What's included

- **Skill** (`skills/ccreward`): the workflow Claude follows to resolve the card, find the MCC, ask the card's questions and report the result. Claude never estimates a reward itself.
- **MCP server** (`https://api.ccreward.app/mcp`): the hosted ccreward server, over Streamable HTTP with OAuth.

The plugin runs no local code, scripts or hooks.

## Signing in

Card search, card details, MCC lookup and transfer partners work without an account. Reward calculations, best-card comparisons, transfer routes and saved cards need a ccreward account: the first time you use one, you're asked to sign in through OAuth. In Claude Code, run `/mcp`, select **ccreward** and choose **Authenticate**.

Calculations use credits on your ccreward account. See [ccreward.app/mcp](https://ccreward.app/mcp) for how credits work.

## Data and privacy

To answer a question, Claude sends ccreward only what it needs: card names, spend amounts, currency, merchant names or MCCs, and your answers to card questions. Saved-card tools read and change the cards in your ccreward account. Nothing is sent anywhere else. See the [privacy policy](https://ccreward.app/privacy) and [terms](https://ccreward.app/terms).

ccreward calculates rewards for cards you already hold. It doesn't recommend cards to apply for or give financial advice.

## Support

- FAQ and contact: [ccreward.app/faq](https://ccreward.app/faq)
- Setup guides for other apps: [developer.ccreward.app/mcp](https://developer.ccreward.app/mcp)
- Source: [github.com/aashishvanand/ccreward-ai](https://github.com/aashishvanand/ccreward-ai)
