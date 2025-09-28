

const MOD = 1000000007;

int countWays(String Y, int B) {
  int n = Y.length;
  List<int> dp = List.filled(n + 1, 0);
  dp[n] = 1;

  for (int i = n - 1; i >= 0; i--) {
    // Ambil 1 karakter
    int val1 = int.parse(Y.substring(i, i + 1));
    if (val1 < B) {
      dp[i] = (dp[i] + dp[i + 1]) % MOD;
    }

    // Ambil 2 karakter (jika ada)
    if (i + 2 <= n) {
      int val2 = int.parse(Y.substring(i, i + 2));
      if (val2 < B) {
        dp[i] = (dp[i] + dp[i + 2]) % MOD;
      }
    }
  }
  return dp[0];
}

void main() {
  // Contoh input:
  int B = 16;
  String Y = "114240";

  int result = countWays(Y, B);
  print(result); // Output: jumlah cara pemecahan
}
