#include <bits/stdc++.h>
using namespace std;
int main() {
    vector<int> arr = {4, 5, 6, 4};
    int k = 3;
    unordered_set<int> s;
    for (int i = 0; i < arr.size(); i++) {
        if (s.count(arr[i])) {
            cout << "true";
            return 0;
        }
        s.insert(arr[i]);
        if (i >= k) {
            s.erase(arr[i - k]);
        }
    }
    cout << "false";
    return 0;
};