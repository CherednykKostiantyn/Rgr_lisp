#include <iostream>
#include <cmath>
#include <iomanip>
#include <fstream>   
using namespace std;

int main() {
    const int N = 20;
    double F[N + 1];

    F[1] = 1.0;
    F[11] = 1.0;

    for (int i = 2; i <= 10; i++) {
        F[i] = F[i - 1] * log(i);
    }

    for (int i = 12; i <= 20; i++) {
        F[i] = F[i - 1] * sqrt(i);
    }

    cout << fixed << setprecision(5);
    for (int i = 1; i <= 20; i++) {
        cout << "F[" << i << "] = " << F[i] << endl;
    }

    ofstream fout("results.txt");
    if (!fout) {
        cerr << "Error opening file for writing!" << endl;
        return 1;
    }

    fout << fixed << setprecision(10);
    for (int i = 1; i <= 20; i++) {
        fout << F[i] << "\n"; 
    }
    fout.close();

    cout << "Values F1..F20 saved to results.txt" << endl;

    return 0;
}
