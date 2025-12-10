#include <iostream>
#include <vector>
#include <algorithm>
#include <string>
using namespace std;

// هنا بنعرف كل عنصر (Item) بالقيمة والوزن
#pragma pack(push, 1)
struct Supplier
{
    int quantity;               // كمية العناصر
    int quantityPrice;          // سعر الكمية
    int purchasedQuantity;      // الكمية المشتراة من المورد
    int purchasedQuantityPrice; // السعر المدفوع للكمية المشتراة
};
#pragma pack(pop)
static_assert(sizeof(Supplier) == 16, "Supplier size must be 16");
// دالة المقارنة لترتيب العناصر حسب القيمة لكل وحدة وزن (value/weight)
bool getBetterSupplier(Supplier supplier1, Supplier supplier2)
{
    double itemsPerCurrency1 = (double)supplier1.quantity / supplier1.quantityPrice;
    double itemsPerCurrency2 = (double)supplier2.quantity / supplier2.quantityPrice;
    return itemsPerCurrency1 > itemsPerCurrency2; // ترتيب تنازلي: الأعلى نسبة يجي أولاً
}

double *suppliersLeaderboard(vector<Supplier> &suppliers)
{
    sort(suppliers.begin(), suppliers.end(), getBetterSupplier);
    double *suppliersRatio = new double[suppliers.size()];
    for (int i = 0; i < suppliers.size(); i++)
    {
        suppliersRatio[i] = (double)suppliers[i].quantity / suppliers[i].quantityPrice;
    }
    return suppliersRatio;
}

// دالة Fractional Knapsack الأصلية (زي ما هي)
double fractionalKnapsack(int budget, vector<Supplier> &suppliers)
{

    sort(suppliers.begin(), suppliers.end(), getBetterSupplier);

    double totalQuantity = 0.0; // القيمة الكلية في الحقيبة
    double totalPrice = 0.0;    // الوزن الكلي في الحقيبة

    // 2. المرور على كل عنصر
    for (auto &supplier : suppliers)
    {
        if (budget >= supplier.quantityPrice)
        {
            // لو الحقيبة فاضية كفاية ناخذ العنصر كله
            budget -= supplier.quantityPrice;  // نقلل الوزن المتبقي
            totalPrice += supplier.quantityPrice; // نضيف الوزن الكامل
            totalQuantity += supplier.quantity; // نضيف القيمة الكاملة
            supplier.purchasedQuantity = supplier.quantity;
            supplier.purchasedQuantityPrice = supplier.quantityPrice;
        }
        else
        {
            // لو الحقيبة أقل من وزن العنصر، ناخذ جزء فقط
            totalQuantity += supplier.quantity * ((double)budget / supplier.quantityPrice);
            totalPrice += supplier.quantityPrice; // نضيف الوزن الكامل
            supplier.purchasedQuantity = supplier.quantity * ((double)budget / supplier.quantityPrice);
            supplier.purchasedQuantityPrice = supplier.quantityPrice * ((double)budget / supplier.quantityPrice);
            break; // الحقيبة امتلأت
        }
    }

    return totalQuantity; // القيمة القصوى الممكنة
}

// ✅✅✅ هنا بس الجديد ✅✅✅
extern "C"
{

    double calculateTotalPrice(
    int budget,
    int *quantity,
    int *quantityPrice,
    int supplierCount
)
{
    vector<Supplier> suppliers;
    Supplier temp;

    double totalPrice = 0.0;

    for (int i = 0; i < supplierCount; i++)
    {
        temp.quantity = quantity[i];
        temp.quantityPrice = quantityPrice[i];
        temp.purchasedQuantity = 0;
        temp.purchasedQuantityPrice = 0;
        suppliers.push_back(temp);
    }

    sort(suppliers.begin(), suppliers.end(), getBetterSupplier);

    for (auto &supplier : suppliers)
    {
        if (budget >= supplier.quantityPrice)
        {
            budget -= supplier.quantityPrice;
            totalPrice += supplier.quantityPrice;
        }
        else
        {
            totalPrice += budget;
            break;
        }
    }

    return totalPrice;
}
    void freeRatios(double *ptr)
    {
        delete[] ptr;
    }
    void freeSuppliers(Supplier *arr)
    {
        delete[] arr;
    }
    Supplier *getSuppliers(int budget, int supplierCount, int *quantity, int *quantityPrice)
    {
        vector<Supplier> suppliers;
        Supplier tempSupplier;
        for (int i = 0; i < supplierCount; i++)
        {
            tempSupplier.quantity = quantity[i];
            tempSupplier.quantityPrice = quantityPrice[i];
            tempSupplier.purchasedQuantity = 0;
            tempSupplier.purchasedQuantityPrice = 0;
            suppliers.push_back(tempSupplier);
        }

        // نطبق fractional knapsack عشان نحسب purchasedQuantity و purchasedQuantityPrice
        fractionalKnapsack(budget, suppliers);

        // ننسخ القيم في مصفوفة من Supplier نرجعها لـ Dart
        Supplier *arr = new Supplier[supplierCount];
        for (int i = 0; i < supplierCount; i++)
        {
            arr[i] = suppliers[i];
        }
        return arr;
    }

    double *leaderboard(int supplierCount, int *quantity, int *quantityPrice)
    {
        vector<Supplier> suppliers;
        Supplier tempSupplier;
        for (int i = 0; i < supplierCount; i++)
        {
            tempSupplier.quantity = quantity[i];
            tempSupplier.quantityPrice = quantityPrice[i];
            tempSupplier.purchasedQuantity = 0;
            tempSupplier.purchasedQuantityPrice = 0;            suppliers.push_back(tempSupplier);
        }
        double *suppliersRatio = suppliersLeaderboard(suppliers);
        return suppliersRatio;
    }
    // دالة wrapper بسيطة عشان Dart تقدر تناديها
    double calculateTotalQuantity(
        int budget,
        int *quantity,      // مصفوفة القيم
        int *quantityPrice, // مصفوفة الأوزان
        int supplierCount   // عدد العناصر
    )
    {
        // تحويل المصفوفات لـ vector
        vector<Supplier> suppliers;
        Supplier tempSupplier;
        for (int i = 0; i < supplierCount; i++)
        {
            tempSupplier.quantity = quantity[i];
            tempSupplier.quantityPrice = quantityPrice[i];
            tempSupplier.purchasedQuantity = 0;
            tempSupplier.purchasedQuantityPrice = 0;

            suppliers.push_back(tempSupplier);
        }
        // استدعاء الدالة الأصلية
        return fractionalKnapsack(budget, suppliers);
    }
}