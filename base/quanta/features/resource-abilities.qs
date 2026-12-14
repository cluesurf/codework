import { Q_Asset } from "quantova/primitives";

contract CoinVault {
  // Q_Asset<Coin> is linear: storable and movable, never copied or silently dropped
  fn mergeCoins(mut a: Q_Asset<Coin>, b: Q_Asset<Coin>) -> Q_Asset<Coin>
    conserves Coin
  {
    a.merge(b);
    return a;
  }

  entry combine(first: Q_Asset<Coin>, second: Q_Asset<Coin>, recipient: Q_Address)
    conserves Coin
  {
    let merged: Q_Asset<Coin> = mergeCoins(first, second);
    send(recipient, merged);
  }
}
