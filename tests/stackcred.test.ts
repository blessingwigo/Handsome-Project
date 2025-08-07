import { Clarinet, Tx, assertEquals } from "clarinet";

Clarinet.test({
  name: "Can issue and verify credentials",
  async fn(chain, accounts) {
    const admin = accounts.get("deployer")!;
    const user = accounts.get("wallet_1")!;

    let block = chain.mineBlock([
      Tx.contractCall("stackcred", "issue-credential", [user.address, '"Clarity Beginner"'], admin.address),
      Tx.contractCall("stackcred", "has-credential", [user.address, '"Clarity Beginner"'], user.address),
    ]);

    block.receipts[0].result.expectOk().expectBool(true);
    block.receipts[1].result.expectOk().expectBool(true);
  },
});
