## 📘 StackCred – On-Chain Micro-Credentials

**StackCred** is a lightweight Clarity smart contract project that enables the decentralized issuance and verification of **skill-based credentials** (like badges, certs, etc.) on the **Stacks blockchain**.

> 🔐 No central authority.
> 🌍 Accessible to everyone.
> 🏆 Built for hackathons and real-world impact.

## 🚀 Features

* 🛠 **Issue** a skill-based credential to a user.
* 🔍 **Verify** if a user holds a given credential.
* 🧾 **Trace** who issued the credential.
* 📦 100% smart contract logic — no external backend.

## 🧠 Use Cases

* **Developers** proving skills without centralized platforms
* **NGOs** issuing digital literacy badges
* **Hackathons** giving on-chain participation certs
* **Teachers** assigning progress-based credentials

## 🧪 How It Works

### 📤 Issue Credential

```clarity
(issue-credential recipient "Clarity Beginner")
```

* `tx-sender` becomes the **issuer**
* `recipient` receives the **credential**

### ✅ Check if User Has Credential

```clarity
(has-credential user "Clarity Beginner")
```

Returns `true` or `false`.

### 👤 Get Issuer of Credential

```clarity
(get-issuer user "Clarity Beginner")
```

Returns the principal (wallet address) that issued it.

## 📂 Project Structure

```
stackcred/
├── contracts/
│   └── stackcred.clar          # Main smart contract
├── tests/
│   └── stackcred_test.ts       # Contract tests
└── Clarinet.toml               # Clarinet project config
```

## 🛠 Usage

### 📥 Prerequisites

* [Clarinet](https://docs.hiro.so/clarinet/get-started/installation)
* Node.js (for testing)

### 🧪 Run Tests

```bash
clarinet test
```

### 🔍 Check Contract

```bash
clarinet check
```

### 🧬 Deploy to Testnet

Use [Hiro Wallet](https://wallet.hiro.so/) + [Stacks Explorer](https://explorer.stacks.co/)
Or deploy with Clarinet + `clarinet integrate` or `stx deploy`.

## 🧑‍💻 Smart Contract Summary

```clarity
(define-map credentials
  { recipient: principal, name: (string-utf8 32) }
  { issuer: principal }
)
```

Simple key-value map storing who issued what to whom.

## 🏁 Hackathon Pitch Highlights

* ✅ **No frontend required**
* 🎓 Democratizes proof of skills
* 🔐 No trust needed — everything is on-chain
* 🔄 Can be expanded with NFTs, DAO votes, staking, or bounties
* 📡 Global use case potential

## 📄 License

MIT License.