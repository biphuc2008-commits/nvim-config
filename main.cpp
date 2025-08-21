#include <bits/stdc++.h>
using namespace std;
// Fast IO
#define fast_io ios::sync_with_stdio(false); cin.tie(nullptr)
// Macros
#define all(x) (x).begin(), (x).end()
#define rall(x) (x).rbegin(), (x).rend()
#define sz(x) ((int)(x).size())
#define pb push_back
#define F first
#define S second
using ll = long long;
using ull = unsigned long long;
using ld = long double;
using pii = pair<int, int>;
using pll = pair<ll, ll>;
using vi = vector<int>;
using vl = vector<ll>;
// Constants
const int INF = 1e9;
const ll LINF = 1e18;
const int MOD = 1e9 + 7;
// Debug (only active if compiled with -DLOCAL)
#ifdef LOCAL
template<typename T> void _print(const T &x) { cerr << x; }
// Special overload for bool to print true/false instead of 1/0
void _print(bool x) { cerr << (x ? "true" : "false"); }
template<typename T1, typename T2> void _print(const pair<T1, T2> &p) { 
    cerr << "{"; _print(p.first); cerr << ","; _print(p.second); cerr << "}"; 
}
template<typename T> void _print(const vector<T> &v) { 
    cerr << "["; 
    for (int i = 0; i < (int)v.size(); i++) { 
        _print(v[i]); 
        if (i + 1 != (int)v.size()) cerr << ","; 
    } 
    cerr << "]"; 
}
// Special case for vector<bool> - only show indices where value is true
void _print(const vector<bool> &v) {
    cerr << "[";
    bool first = true;
    for (int i = 0; i < (int)v.size(); i++) {
        if (v[i]) {
            if (!first) cerr << ",";
            cerr << i;
            first = false;
        }
    }
    cerr << "]";
}
// Special case for bool arrays
template<int N>
void _print(bool (&arr)[N]) {
    cerr << "[";
    bool first = true;
    for (int i = 0; i < N; i++) {
        if (arr[i]) {
            if (!first) cerr << ",";
            cerr << i;
            first = false;
        }
    }
    cerr << "]";
}
template<typename T> void _print(const set<T> &s) {
    cerr << "{";
    bool first = true;
    for (const auto &x : s) {
        if (!first) cerr << ",";
        _print(x);
        first = false;
    }
    cerr << "}";
}
template<typename T> void _print(const multiset<T> &s) {
    cerr << "{";
    bool first = true;
    for (const auto &x : s) {
        if (!first) cerr << ",";
        _print(x);
        first = false;
    }
    cerr << "}";
}
template<typename T1, typename T2> void _print(const map<T1, T2> &m) {
    cerr << "{";
    bool first = true;
    for (const auto &x : m) {
        if (!first) cerr << ",";
        _print(x);
        first = false;
    }
    cerr << "}";
}
#define debug(x) cerr << #x << " = ", _print(x), cerr << "\n"
#else
#define debug(x)
#endif
// Random number generator
mt19937 rng(chrono::steady_clock::now().time_since_epoch().count());
int rand_int(int l, int r) {
    return uniform_int_distribution<int>(l, r)(rng);
}
// Time check (use for profiling)
struct Timer {
    chrono::high_resolution_clock::time_point start;
    Timer() { start = chrono::high_resolution_clock::now(); }
    ~Timer() {
        auto end = chrono::high_resolution_clock::now();
        cerr << "Execution time: " 
             << chrono::duration_cast<chrono::milliseconds>(end - start).count() 
             << " ms\n";
    }
};

void solve() {
    // CODE HERE
}

int main() {
    fast_io;
    int t = 1;
    // cin >> t; 
    while (t--) {
        solve();
    }
    return 0;
}
