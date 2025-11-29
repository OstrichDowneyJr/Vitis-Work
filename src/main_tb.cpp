#include <iostream>
using namespace std;

#include "main.h"


int main() {

    // Test inputs
    int a = 7;
    int b = 5;

    // Call the function
    int result = add_numbers(a, b);

    // Expected output
    int expected = a + b;

    // Print results
    cout << "Test: add_numbers(" << a << ", " << b << ")\n";
    cout << "Result:   " << result << endl;
    cout << "Expected: " << expected << endl;

    // Pass/fail check
    if (result == expected) {
        cout << "STATUS: PASS" << endl;
        return 0;
    } else {
        cout << "STATUS: FAIL" << endl;
        return 1;
    }
}

